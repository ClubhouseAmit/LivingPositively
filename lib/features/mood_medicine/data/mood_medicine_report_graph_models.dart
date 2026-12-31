import 'dart:math' as math;
import 'dart:ui' show Color, Offset, Rect;

import 'package:flutter/foundation.dart' show immutable;

/// One activity of the reported period: a marker lane and a legend entry.
@immutable
class MoodMedicineReportGraphActivity {
  const MoodMedicineReportGraphActivity({
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;
}

/// One check-in on the graph.
@immutable
class MoodMedicineReportGraphPoint {
  MoodMedicineReportGraphPoint({
    required this.mood,
    Iterable<int> activityIndexes = const <int>[],
  }) : activityIndexes = Set<int>.unmodifiable(activityIndexes);

  final int mood;

  /// Positions in [MoodMedicineReportGraph.activities].
  final Set<int> activityIndexes;
}

/// The mood graph of an exported report. PNG and PDF draw the same instance.
@immutable
class MoodMedicineReportGraph {
  MoodMedicineReportGraph({
    required List<MoodMedicineReportGraphPoint> points,
    required List<MoodMedicineReportGraphActivity> activities,
    required this.lineColor,
    required this.gridColor,
    required this.pointCenterColor,
  }) : points = List<MoodMedicineReportGraphPoint>.unmodifiable(points),
       activities = List<MoodMedicineReportGraphActivity>.unmodifiable(
         activities,
       );

  /// Fewer check-ins are drawn as points without a curve.
  static const int minimumCurvePoints = 3;

  /// In time order.
  final List<MoodMedicineReportGraphPoint> points;
  final List<MoodMedicineReportGraphActivity> activities;
  final Color lineColor;
  final Color gridColor;
  final Color pointCenterColor;
}

/// A cubic Bézier segment that starts where the previous one ended.
typedef MoodMedicineReportCurve = ({
  Offset control1,
  Offset control2,
  Offset end,
});

/// Where everything on the graph goes, from the top left corner.
///
/// [scale] is the size of one in-app logical pixel, so both formats keep the
/// app's proportions.
class MoodMedicineReportGraphLayout {
  MoodMedicineReportGraphLayout({
    required this.graph,
    required this.width,
    required this.scale,
    required this.isRtl,
  });

  static const double _plotHeight = 150;
  static const double _padding = 12;
  static const double _bandGap = 8;
  static const double _bandHeight = 36;
  static const double _minimumLane = 6;

  /// Keeps the graph on one PDF page however many activities there are.
  static const double _maximumBand = 420;
  static const double _labelWidth = 62;

  final MoodMedicineReportGraph graph;
  final double width;
  final double scale;

  /// Moves the scale's labels to the reading start. Time still runs from left
  /// to right, as in the app.
  final bool isRtl;

  /// Room for one scale label beside the plot.
  double get labelWidth => _labelWidth * scale;

  double get height =>
      (_plotHeight + _padding * 2) * scale +
      (graph.activities.isEmpty ? 0 : _bandGap * scale + _band);

  double get _band =>
      (graph.activities.length * _minimumLane)
          .clamp(_bandHeight, _maximumBand)
          .toDouble() *
      scale;

  late final Rect plot = Rect.fromLTRB(
    _padding * scale + (isRtl ? 0 : labelWidth),
    _padding * scale,
    width - _padding * scale - (isRtl ? labelWidth : 0),
    (_padding + _plotHeight) * scale,
  );

  /// From mood 5 at the top to mood 1 at the bottom.
  late final List<double> gridLines = <double>[
    for (var mood = 5; mood >= 1; mood--) _yFor(mood),
  ];

  double get gridWidth => scale;

  /// Shrinks with [pointRadius], so the line never hides the points.
  double get lineWidth =>
      (_spacing * 0.3).clamp(0.8 * scale, 3 * scale).toDouble();

  double get _spacing => graph.points.length < 2
      ? plot.width
      : plot.width / (graph.points.length - 1);

  /// Shrinks when there are many check-ins, so each keeps its own point.
  double get pointRadius =>
      (_spacing * 0.4).clamp(0.9 * scale, 5 * scale).toDouble();

  /// Zero when the points touch, where their centers would merge into a tube.
  double get pointCenterRadius =>
      _spacing < pointRadius * 2 ? 0 : pointRadius * 0.4;

  late final List<Offset> points = <Offset>[
    for (final (index, point) in graph.points.indexed)
      Offset(_xFor(index), _yFor(point.mood)),
  ];

  /// Passes through every point and stays between each pair of neighbours, so
  /// it can't leave the scale. Empty below the minimum.
  late final List<MoodMedicineReportCurve> curve = _curve();

  double _xFor(int index) =>
      graph.points.length == 1 ? plot.center.dx : plot.left + _spacing * index;

  double _yFor(int mood) => plot.bottom - plot.height * (mood - 1) / 4;

  /// Monotone cubic interpolation (Fritsch–Carlson).
  List<MoodMedicineReportCurve> _curve() {
    if (points.length < MoodMedicineReportGraph.minimumCurvePoints) {
      return const <MoodMedicineReportCurve>[];
    }
    final steps = <double>[
      for (var i = 0; i + 1 < points.length; i++)
        points[i + 1].dy - points[i].dy,
    ];
    final slopes = <double>[
      steps.first,
      for (var i = 0; i + 1 < steps.length; i++)
        steps[i] * steps[i + 1] <= 0
            ? 0
            : 2 * steps[i] * steps[i + 1] / (steps[i] + steps[i + 1]),
      steps.last,
    ];
    final third = _spacing / 3;
    return <MoodMedicineReportCurve>[
      for (var i = 0; i < steps.length; i++)
        (
          control1: points[i].translate(third, slopes[i] / 3),
          control2: points[i + 1].translate(-third, -slopes[i + 1] / 3),
          end: points[i + 1],
        ),
    ];
  }

  /// One mark under every check-in for each of its activities.
  late final List<({Rect rect, Color color})> markers = _markers();

  List<({Rect rect, Color color})> _markers() {
    if (graph.activities.isEmpty) return const <({Rect rect, Color color})>[];
    final slot = _band / graph.activities.length;
    final gap = math.min(scale, slot / 6);
    final lane = slot - gap;
    final top = plot.bottom + (_padding + _bandGap) * scale;
    final markerWidth = (_spacing * 0.7).clamp(scale, 8 * scale).toDouble();
    return <({Rect rect, Color color})>[
      for (final (index, point) in graph.points.indexed)
        for (final activity in point.activityIndexes)
          (
            rect: Rect.fromLTWH(
              _xFor(index) - markerWidth / 2,
              top + activity * (lane + gap),
              markerWidth,
              lane,
            ),
            color: graph.activities[activity].color,
          ),
    ];
  }
}
