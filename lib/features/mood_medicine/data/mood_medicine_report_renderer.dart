import 'package:flutter/foundation.dart' show immutable, visibleForTesting;
import 'package:flutter/services.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw; // TODO: 0.11 move PDF widgets into ui/

import 'mood_medicine_report_models.dart';
import 'mood_medicine_report_pdf_graph.dart';
import 'mood_medicine_report_text.dart';

export 'mood_medicine_png_report_renderer.dart';

const double _pdfMargin = 36;

/// Builds an accessible, multi-page PDF from a renderer-agnostic report DTO.
class MoodMedicinePdfReportRenderer {
  const MoodMedicinePdfReportRenderer({
    this.fontAsset = 'assets/fonts/CALIBRI.TTF',
    this.emojiFontAsset = 'assets/fonts/NotoEmoji-Regular.ttf',
  });

  final String fontAsset;

  /// Draws, in one color, the emoji that [fontAsset] doesn't have.
  final String emojiFontAsset;

  Future<Uint8List> render(MoodMedicineReportInput input) async {
    final fontData = await rootBundle.load(fontAsset);
    final font = pw.Font.ttf(fontData.buffer.asByteData());
    final emojiFont = pw.Font.ttf(await rootBundle.load(emojiFontAsset));
    final logo = await rootBundle.load(moodMedicineReportLogoAsset);
    final textDirection = input.isRtl
        ? pw.TextDirection.rtl
        : pw.TextDirection.ltr;
    final alignment = input.isRtl
        ? pw.Alignment.centerRight
        : pw.Alignment.centerLeft;
    final textAlign = input.isRtl ? pw.TextAlign.right : pw.TextAlign.left;
    final MoodMedicinePdfContentPlan contentPlan = _buildContentPlan(input);

    final document = pw.Document();
    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(_pdfMargin),
        textDirection: textDirection,
        theme: pw.ThemeData.withFont(
          base: font,
          fontFallback: <pw.Font>[emojiFont],
        ),
        build: (_) => <pw.Widget>[
          _buildPdfHeader(
            input: input,
            logo: pw.MemoryImage(logo.buffer.asUint8List()),
            alignment: alignment,
            textAlign: textAlign,
          ),
          if (input.graph case final graph?) ...<pw.Widget>[
            _buildPdfGraph(input, graph),
            pw.SizedBox(height: AppSpacing.sm),
            if (graph.activities.isNotEmpty) _buildPdfLegend(graph),
          ],
          _buildPdfMessages(input.messages, alignment, textAlign),
          for (final MoodMedicinePdfContentCard card in contentPlan.cards)
            switch (card.kind) {
              MoodMedicinePdfContentCardKind.section => _buildPdfSection(
                card: card,
                alignment: alignment,
                textAlign: textAlign,
              ),
              MoodMedicinePdfContentCardKind.source => _buildPdfSourceCard(
                card: card,
                alignment: alignment,
                textAlign: textAlign,
              ),
            },
        ],
      ),
    );
    return document.save();
  }

  /// Exposes the same bounded cards consumed by [render] for renderer tests.
  @visibleForTesting
  MoodMedicinePdfContentPlan buildContentPlanForTesting(
    MoodMedicineReportInput input,
  ) {
    return _buildContentPlan(input);
  }

  MoodMedicinePdfContentPlan _buildContentPlan(MoodMedicineReportInput input) {
    final List<MoodMedicinePdfContentCard> cards =
        <MoodMedicinePdfContentCard>[];
    final Iterable<MoodMedicineReportSection> nonSourceSections = input
        .buildSections()
        .where((MoodMedicineReportSection section) => !section.isSourceSection);

    for (final MoodMedicineReportSection section in nonSourceSections) {
      final List<String> lines = <String>[
        for (final String line in section.lines) ..._splitPdfLine(line),
      ];
      for (
        var start = 0;
        start < lines.length;
        start += _maximumPdfSectionLinesPerCard
      ) {
        final int end = start + _maximumPdfSectionLinesPerCard > lines.length
            ? lines.length
            : start + _maximumPdfSectionLinesPerCard;
        cards.add(
          MoodMedicinePdfContentCard(
            kind: MoodMedicinePdfContentCardKind.section,
            heading: section.heading,
            fragments: <MoodMedicinePdfContentFragment>[
              for (final String line in lines.sublist(start, end))
                MoodMedicinePdfContentFragment(
                  kind: MoodMedicinePdfContentFragmentKind.line,
                  text: line,
                ),
            ],
          ),
        );
      }
    }

    var includeSourceHeading = true;
    for (final MoodMedicineReportSource source in input.sources) {
      final List<MoodMedicinePdfContentFragment> fragments =
          <MoodMedicinePdfContentFragment>[
            for (final String title in _splitPdfLine(source.title))
              MoodMedicinePdfContentFragment(
                kind: MoodMedicinePdfContentFragmentKind.title,
                text: title,
              ),
            if (source.description?.trim().isNotEmpty ?? false)
              for (final String description in _splitPdfLine(
                source.description!.trim(),
              ))
                MoodMedicinePdfContentFragment(
                  kind: MoodMedicinePdfContentFragmentKind.description,
                  text: description,
                ),
            for (final String url in _splitPdfLine(source.url.toString()))
              MoodMedicinePdfContentFragment(
                kind: MoodMedicinePdfContentFragmentKind.url,
                text: url,
                urlDestination: source.hasSafeHttpsUrl
                    ? source.url.toString()
                    : null,
              ),
          ];
      for (
        var start = 0;
        start < fragments.length;
        start += _maximumPdfSourceFragmentsPerCard
      ) {
        final int end =
            start + _maximumPdfSourceFragmentsPerCard > fragments.length
            ? fragments.length
            : start + _maximumPdfSourceFragmentsPerCard;
        cards.add(
          MoodMedicinePdfContentCard(
            kind: MoodMedicinePdfContentCardKind.source,
            heading: includeSourceHeading ? input.labels.sourcesLabel : null,
            fragments: fragments.sublist(start, end),
          ),
        );
        includeSourceHeading = false;
      }
    }

    return MoodMedicinePdfContentPlan(cards: cards);
  }

  /// The title and dates at the reading start, the logo at the other corner.
  pw.Widget _buildPdfHeader({
    required MoodMedicineReportInput input,
    required pw.ImageProvider logo,
    required pw.Alignment alignment,
    required pw.TextAlign textAlign,
  }) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: AppSpacing.lg),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: <pw.Widget>[
          pw.Expanded(
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              crossAxisAlignment: pw.CrossAxisAlignment.stretch,
              children: <pw.Widget>[
                pw.Align(
                  alignment: alignment,
                  child: pw.Text(
                    _pdfText(input.title),
                    style: pw.TextStyle(fontSize: 24),
                    textAlign: textAlign,
                  ),
                ),
                pw.SizedBox(height: AppSpacing.sm),
                pw.Align(
                  alignment: alignment,
                  child: pw.Text(
                    _pdfText(input.dateRangeLabel),
                    style: pw.TextStyle(fontSize: 12),
                    textAlign: textAlign,
                  ),
                ),
              ],
            ),
          ),
          pw.SizedBox(width: AppSpacing.lg),
          pw.Image(logo, height: 58),
        ],
      ),
    );
  }

  pw.Widget _buildPdfGraph(
    MoodMedicineReportInput input,
    MoodMedicineReportGraph graph,
  ) {
    const labelHeight = 24.0;
    final layout = MoodMedicineReportGraphLayout(
      graph: graph,
      width: PdfPageFormat.a4.width - _pdfMargin * 2,
      scale: 1,
      isRtl: input.isRtl,
    );
    return pw.SizedBox(
      width: layout.width,
      height: layout.height,
      child: pw.Stack(
        children: <pw.Widget>[
          pw.CustomPaint(
            size: PdfPoint(layout.width, layout.height),
            painter: (canvas, _) => paintReportGraphPdf(canvas, layout),
          ),
          for (final (label, y) in [
            (input.labels.highestMoodLabel, layout.gridLines.first),
            (input.labels.lowestMoodLabel, layout.gridLines.last),
          ])
            pw.Positioned(
              left: input.isRtl ? layout.width - layout.labelWidth : 0,
              top: y - labelHeight / 2,
              child: pw.Container(
                width: layout.labelWidth,
                height: labelHeight,
                alignment: input.isRtl
                    ? pw.Alignment.centerRight
                    : pw.Alignment.centerLeft,
                child: pw.Text(
                  _pdfText(label),
                  style: pw.TextStyle(fontSize: 10),
                  textDirection: input.isRtl
                      ? pw.TextDirection.rtl
                      : pw.TextDirection.ltr,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// Names every activity next to its color.
  pw.Widget _buildPdfLegend(MoodMedicineReportGraph graph) {
    const swatch = 10.0;
    const gap = 5.0;
    return pw.Wrap(
      spacing: gap * 3,
      runSpacing: gap,
      children: <pw.Widget>[
        for (final activity in graph.activities)
          pw.Row(
            mainAxisSize: pw.MainAxisSize.min,
            children: <pw.Widget>[
              pw.Container(
                width: swatch,
                height: swatch,
                color: pdfColorOf(activity.color),
              ),
              pw.SizedBox(width: gap),
              pw.ConstrainedBox(
                constraints: pw.BoxConstraints(
                  maxWidth:
                      PdfPageFormat.a4.width - _pdfMargin * 2 - swatch - gap,
                ),
                child: pw.Text(
                  _pdfText(activity.label),
                  style: pw.TextStyle(fontSize: 10),
                  // The full name is in the sections below. One that filled
                  // more than a page here would stop the export.
                  maxLines: 3,
                ),
              ),
            ],
          ),
      ],
    );
  }

  pw.Widget _buildPdfMessages(
    List<String> messages,
    pw.Alignment alignment,
    pw.TextAlign textAlign,
  ) {
    return pw.Container(
      margin: const pw.EdgeInsets.symmetric(vertical: AppSpacing.lg),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.stretch,
        children: <pw.Widget>[
          for (final message in messages)
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: AppSpacing.sm),
              child: pw.Align(
                alignment: alignment,
                child: pw.Text(
                  _pdfText(message),
                  style: pw.TextStyle(fontSize: 11),
                  textAlign: textAlign,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// The PDF fonts have no glyphs for the invisible characters that style or
  /// join emoji, and would print them and skin tones as separate boxes.
  static final RegExp _emojiModifiers = RegExp(
    r'[\u200D\uFE0E\uFE0F\u20E3\u{1F3FB}-\u{1F3FF}\u{E0020}-\u{E007F}]',
    unicode: true,
  );

  String _pdfText(String text) =>
      softWrapReportText(text).replaceAll(_emojiModifiers, '');

  /// Limits one unbroken report line to a card-friendly amount of text while
  /// preserving the visible content and preferring whitespace/soft-wrap marks.
  Iterable<String> _splitPdfLine(String line) sync* {
    const int maximumCharactersPerFragment = 240;
    for (final String paragraph in line.split(RegExp(r'\r\n|\r|\n'))) {
      var remaining = paragraph;
      while (remaining.length > maximumCharactersPerFragment) {
        final int fragmentEnd = _safePdfFragmentEnd(
          remaining,
          maximumCharactersPerFragment,
        );
        final int breakIndex = remaining.lastIndexOf(
          RegExp(r'[\s\u200B]'),
          fragmentEnd - 1,
        );
        final int end = breakIndex > 0 ? breakIndex + 1 : fragmentEnd;
        yield remaining.substring(0, end);
        remaining = remaining.substring(end);
      }
      yield remaining;
    }
  }

  /// Returns a UTF-16 end offset that never separates one Unicode rune.
  int _safePdfFragmentEnd(String text, int proposedEnd) {
    if (proposedEnd >= text.length || proposedEnd == 0) {
      return proposedEnd;
    }

    final int precedingCodeUnit = text.codeUnitAt(proposedEnd - 1);
    final int followingCodeUnit = text.codeUnitAt(proposedEnd);
    final bool splitsSurrogatePair =
        precedingCodeUnit >= 0xd800 &&
        precedingCodeUnit <= 0xdbff &&
        followingCodeUnit >= 0xdc00 &&
        followingCodeUnit <= 0xdfff;
    return splitsSurrogatePair ? proposedEnd - 1 : proposedEnd;
  }

  pw.Widget _buildPdfSection({
    required MoodMedicinePdfContentCard card,
    required pw.Alignment alignment,
    required pw.TextAlign textAlign,
  }) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 16),
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromInt(0xfff7f4ee),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        mainAxisSize: pw.MainAxisSize.min,
        crossAxisAlignment: pw.CrossAxisAlignment.stretch,
        children: <pw.Widget>[
          pw.Align(
            alignment: alignment,
            child: pw.Text(
              _pdfText(card.heading!),
              style: pw.TextStyle(fontSize: 16),
              textAlign: textAlign,
            ),
          ),
          pw.SizedBox(height: 6),
          for (final MoodMedicinePdfContentFragment fragment in card.fragments)
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 4),
              child: pw.Text(
                _pdfText(fragment.text),
                style: pw.TextStyle(fontSize: 11),
                textAlign: textAlign,
              ),
            ),
        ],
      ),
    );
  }

  pw.Widget _buildPdfSourceCard({
    required MoodMedicinePdfContentCard card,
    required pw.Alignment alignment,
    required pw.TextAlign textAlign,
  }) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 16),
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromInt(0xfff7f4ee),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        mainAxisSize: pw.MainAxisSize.min,
        crossAxisAlignment: pw.CrossAxisAlignment.stretch,
        children: <pw.Widget>[
          if (card.heading != null) ...<pw.Widget>[
            pw.Align(
              alignment: alignment,
              child: pw.Text(
                _pdfText(card.heading!),
                style: pw.TextStyle(fontSize: 16),
                textAlign: textAlign,
              ),
            ),
            pw.SizedBox(height: 6),
          ],
          for (final MoodMedicinePdfContentFragment fragment in card.fragments)
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 4),
              child: switch (fragment.kind) {
                MoodMedicinePdfContentFragmentKind.line ||
                MoodMedicinePdfContentFragmentKind.title => pw.Text(
                  _pdfText(fragment.text),
                  style: pw.TextStyle(fontSize: 11),
                  textAlign: textAlign,
                ),
                MoodMedicinePdfContentFragmentKind.description => pw.Text(
                  _pdfText(fragment.text),
                  style: pw.TextStyle(fontSize: 10),
                  textAlign: textAlign,
                ),
                MoodMedicinePdfContentFragmentKind.url => pw.Directionality(
                  textDirection: pw.TextDirection.ltr,
                  child: _buildSourceUrl(fragment),
                ),
              },
            ),
        ],
      ),
    );
  }

  pw.Widget _buildSourceUrl(MoodMedicinePdfContentFragment fragment) {
    final url = pw.Text(
      _pdfText(fragment.text),
      style: pw.TextStyle(fontSize: 9, color: PdfColors.blue),
      textAlign: pw.TextAlign.left,
    );
    if (fragment.urlDestination == null) {
      return url;
    }
    return pw.UrlLink(destination: fragment.urlDestination!, child: url);
  }
}

const int _maximumPdfSectionLinesPerCard = 8;
const int _maximumPdfSourceFragmentsPerCard = 4;

/// Immutable, bounded PDF content consumed by the production renderer.
@immutable
final class MoodMedicinePdfContentPlan {
  MoodMedicinePdfContentPlan({required List<MoodMedicinePdfContentCard> cards})
    : cards = List<MoodMedicinePdfContentCard>.unmodifiable(cards);

  final List<MoodMedicinePdfContentCard> cards;
}

enum MoodMedicinePdfContentCardKind { section, source }

/// A page-safe PDF card. Section cards have at most eight line fragments;
/// source cards have at most four source fragments.
@immutable
final class MoodMedicinePdfContentCard {
  MoodMedicinePdfContentCard({
    required this.kind,
    required List<MoodMedicinePdfContentFragment> fragments,
    this.heading,
  }) : assert(
         kind != MoodMedicinePdfContentCardKind.section || heading != null,
       ),
       assert(
         kind != MoodMedicinePdfContentCardKind.section ||
             fragments.length <= _maximumPdfSectionLinesPerCard,
       ),
       assert(
         kind != MoodMedicinePdfContentCardKind.source ||
             fragments.length <= _maximumPdfSourceFragmentsPerCard,
       ),
       fragments = List<MoodMedicinePdfContentFragment>.unmodifiable(fragments);

  final MoodMedicinePdfContentCardKind kind;

  /// The section heading, or the source heading on the first source card.
  final String? heading;
  final List<MoodMedicinePdfContentFragment> fragments;
}

enum MoodMedicinePdfContentFragmentKind { line, title, description, url }

/// A text fragment in a [MoodMedicinePdfContentCard].
@immutable
final class MoodMedicinePdfContentFragment {
  const MoodMedicinePdfContentFragment({
    required this.kind,
    required this.text,
    this.urlDestination,
  });

  final MoodMedicinePdfContentFragmentKind kind;
  final String text;

  /// The full safe HTTPS destination, retained while visible URL text splits.
  final String? urlDestination;
}
