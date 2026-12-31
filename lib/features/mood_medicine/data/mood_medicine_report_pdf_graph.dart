import 'dart:ui' show Color, Offset;

import 'package:mazilon/features/mood_medicine/data/mood_medicine_report_graph_models.dart';
import 'package:pdf/pdf.dart';

/// Draws the graph with vectors. PDF counts from the bottom of the page.
void paintReportGraphPdf(
  PdfGraphics canvas,
  MoodMedicineReportGraphLayout layout,
) {
  final graph = layout.graph;
  double y(Offset point) => layout.height - point.dy;

  canvas
    ..saveContext()
    ..setStrokeColor(pdfColorOf(graph.gridColor))
    ..setLineWidth(layout.gridWidth);
  for (final line in layout.gridLines) {
    canvas.drawLine(
      layout.plot.left,
      layout.height - line,
      layout.plot.right,
      layout.height - line,
    );
  }
  canvas.strokePath();

  for (final marker in layout.markers) {
    canvas
      ..setFillColor(pdfColorOf(marker.color))
      ..drawRect(
        marker.rect.left,
        y(marker.rect.bottomLeft),
        marker.rect.width,
        marker.rect.height,
      )
      ..fillPath();
  }

  if (layout.curve.isNotEmpty) {
    canvas
      ..setStrokeColor(pdfColorOf(graph.lineColor))
      ..setLineWidth(layout.lineWidth)
      ..setLineCap(PdfLineCap.round)
      ..setLineJoin(PdfLineJoin.round)
      ..moveTo(layout.points.first.dx, y(layout.points.first));
    for (final part in layout.curve) {
      canvas.curveTo(
        part.control1.dx,
        y(part.control1),
        part.control2.dx,
        y(part.control2),
        part.end.dx,
        y(part.end),
      );
    }
    canvas.strokePath();
  }

  for (final (color, radius) in [
    (graph.lineColor, layout.pointRadius),
    if (layout.pointCenterRadius > 0)
      (graph.pointCenterColor, layout.pointCenterRadius),
  ]) {
    canvas.setFillColor(pdfColorOf(color));
    for (final point in layout.points) {
      canvas
        ..drawEllipse(point.dx, y(point), radius, radius)
        ..fillPath();
    }
  }
  canvas.restoreContext();
}

PdfColor pdfColorOf(Color color) => PdfColor.fromInt(color.toARGB32());
