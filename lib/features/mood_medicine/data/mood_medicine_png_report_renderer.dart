import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_report_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_report_text.dart';

/// Renders the same report content as a portable PNG without relying on a
/// screenshot of the dashboard widget tree.
class MoodMedicinePngReportRenderer {
  const MoodMedicinePngReportRenderer({
    this.width = 1200,
    this.horizontalPadding = 60,
    this.maxImageHeight = 16000,
  }) : assert(width > 0),
       assert(horizontalPadding >= 0),
       assert(width > horizontalPadding * 2),
       assert(maxImageHeight > 0);

  final double width;
  final double horizontalPadding;
  final int maxImageHeight;

  /// The height/width ratio of a portrait A4 page.
  static const double a4PortraitAspectRatio = 297 / 210;

  static const ui.Color _paper = ui.Color(0xfffdfbf7);
  static const ui.Color _text = ui.Color(0xff352c22);
  static const ui.Color _mutedText = ui.Color(0xff625a50);
  static const ui.Color _headingText = ui.Color(0xff5d4531);
  static const double _logoHeight = 120;
  static const double _graphScale = 2.2;

  Future<Uint8List> render(MoodMedicineReportInput input) async {
    // This small raster buffer keeps antialiased glyphs inside the configured
    // safe margin when the logical canvas is encoded as a PNG.
    final contentInset = horizontalPadding + 2;
    final contentWidth = width - contentInset * 2;
    final logo = await _loadLogo();
    try {
      return await _draw(_blocks(input, logo, contentWidth), contentInset);
    } finally {
      logo.dispose();
    }
  }

  List<_PngBlock> _blocks(
    MoodMedicineReportInput input,
    ui.Image logo,
    double contentWidth,
  ) => <_PngBlock>[
    _header(input, logo, contentWidth),
    if (input.graph case final graph?) ..._graph(input, graph, contentWidth),
    for (final message in input.messages)
      _textBlock(input, message, contentWidth, size: 18, after: 12),
    const _PngBlock(16),
    for (final section in input.buildSections())
      ..._section(input, section, contentWidth),
  ];

  Future<Uint8List> _draw(List<_PngBlock> blocks, double contentInset) async {
    final contentHeight = blocks.fold<double>(
      contentInset * 2,
      (height, block) => height + block.height,
    );
    final imageHeight = math
        .max(contentHeight, width * a4PortraitAspectRatio)
        .ceilToDouble();
    if (imageHeight > maxImageHeight) {
      throw MoodMedicinePngReportTooLargeException(maxImageHeight);
    }

    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder)
      ..drawRect(
        ui.Rect.fromLTWH(0, 0, width, imageHeight),
        ui.Paint()..color = _paper,
      )
      ..clipRect(
        ui.Rect.fromLTRB(
          contentInset,
          contentInset,
          width - contentInset,
          imageHeight - contentInset,
        ),
      )
      ..translate(contentInset, contentInset);
    for (final block in blocks) {
      block.paint?.call(canvas);
      canvas.translate(0, block.height);
    }
    return _encode(recorder.endRecording(), imageHeight);
  }

  Future<ui.Image> _loadLogo() async {
    final data = await rootBundle.load(moodMedicineReportLogoAsset);
    final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    final frame = await codec.getNextFrame();
    codec.dispose();
    return frame.image;
  }

  Future<Uint8List> _encode(ui.Picture picture, double imageHeight) async {
    final image = await picture.toImage(width.ceil(), imageHeight.toInt());
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    picture.dispose();
    if (byteData == null) {
      throw StateError('Could not encode the mood medicine PNG report.');
    }
    return Uint8List.fromList(byteData.buffer.asUint8List());
  }

  /// The title and dates at the reading start, the logo at the other corner.
  _PngBlock _header(
    MoodMedicineReportInput input,
    ui.Image logo,
    double contentWidth,
  ) {
    final logoWidth = _logoHeight * logo.width / logo.height;
    final textWidth = contentWidth - logoWidth - 24;
    final title = _paragraph(
      input.title,
      textWidth,
      input.textDirection,
      size: 32,
      bold: true,
    );
    final dates = _paragraph(
      input.dateRangeLabel,
      textWidth,
      input.textDirection,
      size: 20,
      color: _mutedText,
    );
    final textLeft = input.isRtl ? logoWidth + 24 : 0.0;
    final logoLeft = input.isRtl ? 0.0 : contentWidth - logoWidth;
    return _PngBlock(
      math.max(title.height + 8 + dates.height, _logoHeight) + 28,
      (canvas) => canvas
        ..drawParagraph(title, ui.Offset(textLeft, 0))
        ..drawParagraph(dates, ui.Offset(textLeft, title.height + 8))
        ..drawImageRect(
          logo,
          ui.Rect.fromLTWH(
            0,
            0,
            logo.width.toDouble(),
            logo.height.toDouble(),
          ),
          ui.Rect.fromLTWH(logoLeft, 0, logoWidth, _logoHeight),
          ui.Paint()..filterQuality = ui.FilterQuality.high,
        ),
    );
  }

  List<_PngBlock> _graph(
    MoodMedicineReportInput input,
    MoodMedicineReportGraph graph,
    double contentWidth,
  ) {
    final layout = MoodMedicineReportGraphLayout(
      graph: graph,
      width: contentWidth,
      scale: _graphScale,
      isRtl: input.isRtl,
    );
    return <_PngBlock>[
      _PngBlock(
        layout.height + 20,
        (canvas) => _paintGraph(canvas, layout, input),
      ),
      if (graph.activities.isNotEmpty) _legend(input, graph, contentWidth),
      const _PngBlock(16),
    ];
  }

  void _paintGraph(
    ui.Canvas canvas,
    MoodMedicineReportGraphLayout layout,
    MoodMedicineReportInput input,
  ) {
    final graph = layout.graph;
    final plot = layout.plot;
    final grid = ui.Paint()
      ..color = graph.gridColor
      ..strokeWidth = layout.gridWidth;
    for (final y in layout.gridLines) {
      canvas.drawLine(ui.Offset(plot.left, y), ui.Offset(plot.right, y), grid);
    }
    for (final (label, y) in [
      (input.labels.highestMoodLabel, layout.gridLines.first),
      (input.labels.lowestMoodLabel, layout.gridLines.last),
    ]) {
      final paragraph = _paragraph(
        label,
        layout.labelWidth,
        input.textDirection,
        size: 20,
        color: _mutedText,
      );
      canvas.drawParagraph(
        paragraph,
        ui.Offset(
          input.isRtl ? layout.width - layout.labelWidth : 0,
          y - paragraph.height / 2,
        ),
      );
    }
    for (final marker in layout.markers) {
      canvas.drawRect(marker.rect, ui.Paint()..color = marker.color);
    }
    if (layout.curve.isNotEmpty) {
      final path = ui.Path()
        ..moveTo(layout.points.first.dx, layout.points.first.dy);
      for (final part in layout.curve) {
        path.cubicTo(
          part.control1.dx,
          part.control1.dy,
          part.control2.dx,
          part.control2.dy,
          part.end.dx,
          part.end.dy,
        );
      }
      canvas.drawPath(
        path,
        ui.Paint()
          ..color = graph.lineColor
          ..strokeWidth = layout.lineWidth
          ..strokeCap = ui.StrokeCap.round
          ..strokeJoin = ui.StrokeJoin.round
          ..style = ui.PaintingStyle.stroke,
      );
    }
    for (final (color, radius) in [
      (graph.lineColor, layout.pointRadius),
      (graph.pointCenterColor, layout.pointCenterRadius),
    ]) {
      for (final point in layout.points) {
        canvas.drawCircle(point, radius, ui.Paint()..color = color);
      }
    }
  }

  /// Names every activity next to its color, wrapping from the reading start.
  _PngBlock _legend(
    MoodMedicineReportInput input,
    MoodMedicineReportGraph graph,
    double contentWidth,
  ) {
    const swatch = 22.0;
    const gap = 10.0;
    const rowGap = 12.0;
    final entries = <({ui.Paragraph name, ui.Color color, ui.Offset offset})>[];
    var x = 0.0;
    var y = 0.0;
    var rowHeight = 0.0;
    for (final activity in graph.activities) {
      final name = _paragraph(
        activity.label,
        contentWidth - swatch - gap,
        input.textDirection,
        size: 20,
        shrink: true,
      );
      final entryWidth = swatch + gap + name.width;
      if (x > 0 && x + entryWidth > contentWidth) {
        x = 0;
        y += rowHeight + rowGap;
        rowHeight = 0;
      }
      entries.add((
        name: name,
        color: activity.color,
        offset: ui.Offset(input.isRtl ? contentWidth - x - swatch : x, y),
      ));
      rowHeight = math.max(rowHeight, name.height);
      x += entryWidth + gap * 3;
    }
    return _PngBlock(y + rowHeight + rowGap, (canvas) {
      for (final (:name, :color, :offset) in entries) {
        canvas
          ..drawRect(
            offset & const ui.Size.square(swatch),
            ui.Paint()..color = color,
          )
          ..drawParagraph(
            name,
            offset.translate(
              input.isRtl ? -gap - name.width : swatch + gap,
              0,
            ),
          );
      }
    });
  }

  List<_PngBlock> _section(
    MoodMedicineReportInput input,
    MoodMedicineReportSection section,
    double contentWidth,
  ) => <_PngBlock>[
    _textBlock(
      input,
      section.heading,
      contentWidth,
      size: 22,
      bold: true,
      color: _headingText,
    ),
    for (final line in section.lines)
      _textBlock(input, line, contentWidth, size: 16),
    const _PngBlock(14),
  ];

  _PngBlock _textBlock(
    MoodMedicineReportInput input,
    String text,
    double contentWidth, {
    required double size,
    bool bold = false,
    ui.Color color = _text,
    double after = 8,
  }) {
    final paragraph = _paragraph(
      text,
      contentWidth,
      input.textDirection,
      size: size,
      bold: bold,
      color: color,
    );
    return _PngBlock(
      paragraph.height + after,
      (canvas) => canvas.drawParagraph(paragraph, ui.Offset.zero),
    );
  }

  /// [shrink] makes the paragraph as narrow as its longest line.
  ui.Paragraph _paragraph(
    String text,
    double maxWidth,
    ui.TextDirection textDirection, {
    required double size,
    bool bold = false,
    ui.Color color = _text,
    bool shrink = false,
  }) {
    final builder =
        ui.ParagraphBuilder(
            ui.ParagraphStyle(
              textAlign: textDirection == ui.TextDirection.rtl
                  ? ui.TextAlign.right
                  : ui.TextAlign.left,
              textDirection: textDirection,
            ),
          )
          ..pushStyle(
            ui.TextStyle(
              color: color,
              fontSize: size,
              fontWeight: bold ? ui.FontWeight.w600 : ui.FontWeight.w400,
            ),
          )
          ..addText(softWrapReportText(text));
    final paragraph = builder.build()
      ..layout(ui.ParagraphConstraints(width: maxWidth));
    return shrink
        ? (paragraph..layout(
            ui.ParagraphConstraints(
              width: math.min(
                maxWidth,
                paragraph.longestLine.ceilToDouble() + 1,
              ),
            ),
          ))
        : paragraph;
  }
}

/// A single PNG cannot safely remain both legible and within common canvas
/// limits for arbitrarily long notes. Callers can offer the PDF alternative.
class MoodMedicinePngReportTooLargeException implements Exception {
  const MoodMedicinePngReportTooLargeException(this.maxImageHeight);

  final int maxImageHeight;
}

/// Full-width content of a known height; without [paint] it is empty space.
class _PngBlock {
  const _PngBlock(this.height, [this.paint]);

  final double height;
  final void Function(ui.Canvas canvas)? paint;
}
