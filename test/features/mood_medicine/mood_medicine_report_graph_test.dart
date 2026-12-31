import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_report_graph_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_report_text.dart';

const _movement = Color(0xFF1875D1);
const _music = Color(0xFF0899CC);

MoodMedicineReportGraphLayout _layout(
  List<int> moods, {
  Map<int, Set<int>> activities = const <int, Set<int>>{},
  int activityCount = 2,
  bool isRtl = false,
}) => MoodMedicineReportGraphLayout(
  graph: MoodMedicineReportGraph(
    points: <MoodMedicineReportGraphPoint>[
      for (final (index, mood) in moods.indexed)
        MoodMedicineReportGraphPoint(
          mood: mood,
          activityIndexes: activities[index] ?? const <int>{},
        ),
    ],
    activities: <MoodMedicineReportGraphActivity>[
      for (var i = 0; i < activityCount; i++)
        MoodMedicineReportGraphActivity(
          label: 'Activity $i',
          color: i.isEven ? _movement : _music,
        ),
    ],
    lineColor: const Color(0xFFB44FDD),
    gridColor: const Color(0xFFD0D0D0),
    pointCenterColor: const Color(0xFFFFFFFF),
  ),
  width: 500,
  scale: 1,
  isRtl: isRtl,
);

/// Heights along the whole curve.
List<double> _curveHeights(MoodMedicineReportGraphLayout layout) {
  final heights = <double>[];
  var from = layout.points.first;
  for (final part in layout.curve) {
    for (var step = 0; step <= 50; step++) {
      final t = step / 50;
      final u = 1 - t;
      heights.add(
        u * u * u * from.dy +
            3 * u * u * t * part.control1.dy +
            3 * u * t * t * part.control2.dy +
            t * t * t * part.end.dy,
      );
    }
    from = part.end;
  }
  return heights;
}

void main() {
  test('keeps numbers whole when it adds soft breaks', () {
    // A break would make right-to-left PDF text print 5/5.3.
    expect(softWrapReportText('3.5/5'), '3.5/5');
    expect(softWrapReportText('a/b.c'), 'a/\u200Bb.\u200Bc');
    expect(
      softWrapReportText('👩‍👩‍👧' * 8).replaceAll('\u200B', ''),
      '👩‍👩‍👧' * 8,
    );
    expect(
      softWrapReportText('👩‍👩‍👧' * 8),
      isNot(contains(RegExp('\u200D\u200B|\u200B\u200D'))),
    );
  });

  group('MoodMedicineReportGraphLayout', () {
    test('keeps the curve of 1, 5, 5, 1 inside the scale', () {
      final layout = _layout(<int>[1, 5, 5, 1]);

      expect(
        layout.curve.map((part) => part.end),
        layout.points.skip(1),
        reason: 'the curve passes through every point',
      );
      for (final height in _curveHeights(layout)) {
        expect(height, greaterThanOrEqualTo(layout.gridLines.first - 1e-6));
        expect(height, lessThanOrEqualTo(layout.gridLines.last + 1e-6));
      }
    });

    test('keeps random curves between their neighbouring points', () {
      final random = math.Random(473);
      for (var run = 0; run < 50; run++) {
        final layout = _layout(<int>[
          for (var i = 0; i < 12; i++) 1 + random.nextInt(5),
        ]);
        var from = layout.points.first;
        for (final part in layout.curve) {
          final low = math.min(from.dy, part.end.dy) - 1e-6;
          final high = math.max(from.dy, part.end.dy) + 1e-6;
          expect(part.control1.dy, inInclusiveRange(low, high));
          expect(part.control2.dy, inInclusiveRange(low, high));
          from = part.end;
        }
      }
    });

    test('puts each mood on its own line, the oldest check-in on the left', () {
      for (final isRtl in <bool>[false, true]) {
        final layout = _layout(<int>[1, 2, 3, 4, 5], isRtl: isRtl);

        expect(
          layout.points.map((point) => point.dy),
          layout.gridLines.reversed,
        );
        expect(layout.points.first.dx, layout.plot.left);
        expect(layout.points.last.dx, layout.plot.right);
      }
    });

    test('leaves room for the scale names at the reading start', () {
      final ltr = _layout(<int>[1, 2, 3]);
      final rtl = _layout(<int>[1, 2, 3], isRtl: true);

      expect(ltr.plot.left, greaterThan(ltr.labelWidth));
      expect(rtl.width - rtl.plot.right, greaterThan(rtl.labelWidth));
      expect(ltr.plot.width, rtl.plot.width);
    });

    test('draws one or two check-ins without a curve', () {
      expect(_layout(<int>[4]).curve, isEmpty);
      expect(
        _layout(<int>[4]).points.single.dx,
        _layout(<int>[4]).plot.center.dx,
      );
      expect(_layout(<int>[4, 2]).curve, isEmpty);
      expect(_layout(<int>[4, 2]).points, hasLength(2));
      expect(_layout(<int>[4, 2, 3]).curve, hasLength(2));
    });

    test(
      'marks every check-in under its point in the lane of its activity',
      () {
        final layout = _layout(
          <int>[2, 5, 3],
          activities: <int, Set<int>>{
            0: <int>{0},
            2: <int>{0, 1},
          },
        );

        expect(layout.markers.map((marker) => marker.color), <Color>[
          _movement,
          _movement,
          _music,
        ]);
        expect(
          layout.markers.map((marker) => marker.rect.center.dx),
          <double>[
            layout.points[0].dx,
            layout.points[2].dx,
            layout.points[2].dx,
          ].map((dx) => moreOrLessEquals(dx, epsilon: 1e-6)),
        );
        expect(
          layout.markers[1].rect.bottom,
          lessThan(layout.markers[2].rect.top),
        );
        expect(
          layout.markers.last.rect.bottom,
          lessThanOrEqualTo(layout.height),
        );
      },
    );

    test('has no marker area without activities', () {
      final bare = _layout(<int>[2, 5, 3], activityCount: 0);

      expect(bare.markers, isEmpty);
      expect(bare.height, lessThan(_layout(<int>[2, 5, 3]).height));
    });

    test('keeps a visible point for each of a thousand check-ins', () {
      final layout = _layout(<int>[for (var i = 0; i < 1000; i++) 1 + i % 5]);

      expect(layout.points.toSet(), hasLength(1000));
      expect(layout.pointRadius * 2, greaterThan(layout.lineWidth));
      expect(layout.pointCenterRadius, 0, reason: 'they touch');
      expect(_layout(<int>[1, 2, 3]).pointCenterRadius, greaterThan(0));
      expect(layout.pointRadius, lessThan(_layout(<int>[1, 2, 3]).pointRadius));
    });

    test('fits on one page with a very long list of activities', () {
      final layout = _layout(
        <int>[2, 5, 3],
        activityCount: 200,
        activities: <int, Set<int>>{
          0: <int>{199},
        },
      );

      expect(layout.height, lessThan(700));
      expect(layout.markers.single.rect.height, greaterThan(0));
      expect(
        layout.markers.single.rect.bottom,
        lessThanOrEqualTo(layout.height),
      );
    });
  });
}
