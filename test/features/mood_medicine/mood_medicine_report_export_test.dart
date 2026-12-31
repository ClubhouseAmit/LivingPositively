import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/design_system/tokens/colors.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_report_exporter.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_report_renderer.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_repository.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_source_link_service.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_content.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_insights.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_state.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:mazilon/pages/mood_medicine_page.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/widget_test_scaffold.dart';

class _MockRepository extends Mock implements MoodMedicineRepository {}

class _MockExportService extends Mock
    implements MoodMedicineReportExportService {}

class _MockSourceLinkService extends Mock
    implements MoodMedicineSourceLinkService {}

class _FakeReport extends Fake implements MoodMedicineBuiltReport {}

class _FakeInput extends Fake implements MoodMedicineReportInput {}

MoodMedicineEntry _entry(
  String day,
  int mood, {
  int hour = 8,
  List<String> activities = const <String>[],
  String? note,
}) => MoodMedicineEntry(
  id: '$day-$hour',
  occurredAtUtc: DateTime.parse('${day}T00:00:00Z').add(Duration(hours: hour)),
  localDayKey: day,
  mood: mood,
  activityIds: activities,
  customActivityLabelSnapshots: <String, String>{
    if (activities.contains('garden')) 'garden': 'Garden 🌿',
  },
  note: note,
);

/// Exports from the real page and returns what both renderers receive.
Future<MoodMedicineReportInput> _export(
  WidgetTester tester,
  List<MoodMedicineEntry> entries, {
  String language = 'en',
  MoodMedicineInsightRange range = MoodMedicineInsightRange.month,
  DateTime? openedAt,
  DateTime? exportedAt,
  bool includeNotes = false,
  String? highlight,
  ThemeData? theme,
}) async {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final repository = _MockRepository();
  when(repository.loadSnapshot).thenAnswer(
    (_) async =>
        MoodMedicineLoadedSnapshot(MoodMedicineSnapshot(entries: entries)),
  );
  var now = openedAt ?? DateTime(2026, 12, 27, 12);
  late MoodMedicineReportInput input;
  final exporter = _MockExportService();
  when(() => exporter.build(any(), any())).thenAnswer((invocation) async {
    input = invocation.positionalArguments[0] as MoodMedicineReportInput;
    return MoodMedicineBuiltReport(
      bytes: Uint8List(1),
      fileName: 'report.pdf',
      format: MoodMedicineReportFormat.pdf,
    );
  });
  when(
    () => exporter.deliver(any(), shareText: any(named: 'shareText')),
  ).thenAnswer(
    (_) async => const MoodMedicineReportDelivery(
      MoodMedicineReportDeliveryStatus.delivered,
    ),
  );
  final viewModel = MoodMedicineViewModel(
    repository,
    exporter,
    sourceLinkService: _MockSourceLinkService(),
    incidentLoggerService: NoopIncidentLoggerService(),
    clock: () => now,
  );
  await tester.pumpWidget(
    MaterialApp(
      key: UniqueKey(),
      locale: Locale(language),
      theme: theme,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: MoodMedicinePage(viewModel: viewModel),
    ),
  );
  await tester.pumpAndSettle();
  viewModel.selectRange(range);
  if (highlight != null) viewModel.setHighlightedActivity(highlight);
  viewModel.setReportOptions(includeNotes: includeNotes);
  now = exportedAt ?? now;
  final outcome = await viewModel.buildReport();
  expect(outcome, isA<MoodMedicineReportBuiltOutcome>());
  expect(await viewModel.shareBuiltReport(shareText: 'Report'), isTrue);
  return input;
}

List<int> _moods(MoodMedicineReportInput input) => <int>[
  for (final point in input.graph!.points) point.mood,
];

List<List<Object>> _graphContent(MoodMedicineReportInput input) =>
    <List<Object>>[
      for (final point in input.graph!.points)
        <Object>[point.mood, ...point.activityIndexes],
      for (final activity in input.graph!.activities)
        <Object>[activity.label, activity.color],
      <Object>[
        input.graph!.lineColor,
        input.graph!.gridColor,
        input.graph!.pointCenterColor,
      ],
    ];

const _movement = MoodMedicineContent.physicalActivityId;
const _music = MoodMedicineContent.musicId;

void main() {
  setUpAll(() {
    registerFallbackValue(_FakeInput());
    registerFallbackValue(_FakeReport());
    registerFallbackValue(MoodMedicineReportFormat.pdf);
  });

  group('exported mood report', () {
    testWidgets('has the graph of the app with a named color per activity', (
      tester,
    ) async {
      final input = await _export(tester, <MoodMedicineEntry>[
        _entry('2026-12-05', 5, hour: 10, activities: <String>['garden']),
        _entry('2026-12-05', 2, activities: <String>[_music, _movement]),
        _entry('2026-12-07', 3),
        _entry('2026-11-30', 1, activities: <String>['laughter']),
      ]);

      expect(_moods(input), <int>[2, 5, 3]);
      expect(
        input.graph!.activities.map((activity) => activity.label),
        <String>['Movement', 'Music', 'Garden 🌿'],
      );
      expect(input.graph!.activities.map((activity) => activity.color), <Color>[
        MoodMedicineContent.activityColors[_movement]!,
        MoodMedicineContent.activityColors[_music]!,
        AppColors.statusSuccess,
      ]);
      expect(
        input.graph!.points.map((point) => point.activityIndexes),
        <Set<int>>[
          <int>{0, 1},
          <int>{2},
          <int>{},
        ],
      );
    });

    testWidgets('looks the same with a highlight and in dark mode', (
      tester,
    ) async {
      final entries = <MoodMedicineEntry>[
        _entry('2026-12-05', 2, activities: <String>[_music, 'garden']),
        _entry('2026-12-06', 4, activities: <String>[_movement]),
        _entry('2026-12-07', 3),
      ];
      final plain = await _export(tester, entries);
      final changed = await _export(
        tester,
        entries,
        highlight: _music,
        theme: ThemeData.dark(),
      );

      expect(_graphContent(changed), _graphContent(plain));
      expect(changed.buildTextContent(), plain.buildTextContent());
    });

    testWidgets('compares days only with three of each kind', (tester) async {
      List<MoodMedicineEntry> entries(int daysWith) => <MoodMedicineEntry>[
        for (var day = 1; day <= 6; day++)
          _entry(
            '2026-12-0$day',
            day <= daysWith ? 5 : 2,
            activities: <String>[if (day <= daysWith) _music],
          ),
      ];

      final compared = await _export(tester, entries(3));
      expect(compared.associations.single.activityLabel, 'Music');
      expect(
        compared.buildTextContent(),
        contains('Association does not mean causation.'),
      );
      final tooFew = await _export(tester, entries(2));
      expect(tooFew.associations, isEmpty);
      expect(tooFew.buildTextContent(), isNot(contains('causation')));
    });

    testWidgets('shows the mood only for a day without activities', (
      tester,
    ) async {
      final mixed = await _export(tester, <MoodMedicineEntry>[
        _entry('2026-12-05', 2),
        _entry('2026-12-06', 4, activities: <String>[_music]),
      ]);
      final mood = mixed.buildSections().first;
      expect(mood.lines, <String>[
        'December 5, 2026: Mood trend 2/5',
        'December 6, 2026: Mood trend 4/5 - Activities: Music',
      ]);

      final bare = await _export(tester, <MoodMedicineEntry>[
        _entry('2026-12-05', 2),
      ]);
      expect(bare.graph!.activities, isEmpty);
      expect(
        bare.buildSections().map((section) => section.heading),
        <String>['Mood trend', 'Educational sources'],
      );
    });

    testWidgets('writes the period up to the day of export', (tester) async {
      final entries = <MoodMedicineEntry>[
        _entry('2026-11-30', 1),
        _entry('2026-12-20', 2),
        _entry('2026-12-21', 3),
        _entry('2026-12-27', 4),
      ];
      final month = await _export(tester, entries);
      expect(month.dateRangeLabel, 'December 1, 2026 to December 27, 2026');
      expect(_moods(month), <int>[2, 3, 4]);

      final week = await _export(
        tester,
        entries,
        range: MoodMedicineInsightRange.week,
      );
      expect(week.dateRangeLabel, 'December 21, 2026 to December 27, 2026');
      expect(_moods(week), <int>[3, 4]);

      final today = await _export(
        tester,
        entries,
        range: MoodMedicineInsightRange.day,
      );
      expect(today.dateRangeLabel, 'December 27, 2026');
      expect(_moods(today), <int>[4]);
    });

    testWidgets('uses the day of export when the screen was opened before', (
      tester,
    ) async {
      final input = await _export(
        tester,
        <MoodMedicineEntry>[
          _entry('2026-12-31', 1, note: 'December note'),
          _entry('2027-01-01', 5),
        ],
        openedAt: DateTime(2026, 12, 31, 23, 59),
        exportedAt: DateTime(2027, 1, 1, 0, 1),
        includeNotes: true,
      );

      expect(input.dateRangeLabel, 'January 1, 2027');
      expect(_moods(input), <int>[5]);
      expect(input.buildTextContent(), isNot(contains('December')));
    });

    testWidgets('says that a busy year leaves out older check-ins', (
      tester,
    ) async {
      final input = await _export(
        tester,
        <MoodMedicineEntry>[
          _entry('2026-01-02', 1),
          for (var i = 0; i < 1000; i++) _entry('2026-02-03', 4, hour: i),
        ],
        range: MoodMedicineInsightRange.year,
      );

      expect(input.graph!.points, hasLength(1000));
      expect(_moods(input).toSet(), <int>{4});
      expect(
        input.messages.first,
        'Showing the latest 1000 check-ins; 1 older check-in is not shown.',
      );
    });

    for (final (language, minimum, always, noEntries)
        in <
          (
            String,
            String,
            String,
            String,
          )
        >[
          (
            'en',
            'A few more check-ins and your mood trend will appear here. '
                'You have {N} so far.',
            'The more you check in, the more useful this report becomes for you.',
            'No check-ins in this range yet.',
          ),
          (
            'he',
            'עוד כמה בדיקות ומגמת מצב הרוח תופיע כאן. עד עכשיו יש {N}.',
            'ככל שנוספות בדיקות, הדוח הזה נעשה שימושי יותר עבורך.',
            '',
          ),
          (
            'ar',
            'بضعة تسجيلات أخرى وسيظهر اتجاه مزاجك هنا. لديك {N} حتى الآن.',
            'كلما أضفت تسجيلات أكثر، أصبح هذا التقرير أكثر فائدة لك.',
            '',
          ),
        ]) {
      testWidgets('encourages in $language below three check-ins', (
        tester,
      ) async {
        for (var count = 0; count <= 3; count++) {
          final input = await _export(tester, <MoodMedicineEntry>[
            for (var i = 0; i < count; i++) _entry('2026-12-05', 3, hour: i),
          ], language: language);

          expect(input.messages, <String>[
            if (count < 3) minimum.replaceAll('{N}', '$count'),
            always,
          ]);
          expect(input.graph?.points.length ?? 0, count);
          if (count == 0) {
            expect(input.buildSections().single.isSourceSection, isTrue);
          }
          if (noEntries.isNotEmpty) {
            expect(input.buildTextContent(), isNot(contains(noEntries)));
          }
        }
      });
    }

    for (final (language, period, day, lowest, highest)
        in <
          (
            String,
            String,
            String,
            String,
            String,
          )
        >[
          (
            'en',
            'December 1, 2026 to December 27, 2026',
            'December 5, 2026',
            'Very low',
            'Very good',
          ),
          (
            'he',
            '1 בדצמבר 2026 עד 27 בדצמבר 2026',
            '5 בדצמבר 2026',
            'נמוך מאוד',
            'טוב מאוד',
          ),
          (
            'ar',
            '١ ديسمبر ٢٠٢٦ إلى ٢٧ ديسمبر ٢٠٢٦',
            '٥ ديسمبر ٢٠٢٦',
            'منخفض جدًا',
            'جيد جدًا',
          ),
        ]) {
      testWidgets('writes dates, scale and notes in $language', (tester) async {
        final input = await _export(
          tester,
          <MoodMedicineEntry>[
            _entry('2026-12-05', 4, hour: 18, note: 'Second 😊\nlong note'),
            _entry('2026-12-05', 2, hour: 7, note: 'First 🌿'),
          ],
          language: language,
          includeNotes: true,
        );

        expect(input.dateRangeLabel, period);
        expect(input.labels.lowestMoodLabel, lowest);
        expect(input.labels.highestMoodLabel, highest);
        expect(input.isRtl, language != 'en');
        expect(_moods(input), <int>[2, 4], reason: 'oldest first');
        final notes = input.buildSections().singleWhere(
          (section) => section.heading == input.labels.notesLabel,
        );
        expect(notes.lines, <String>[
          '$day: First 🌿\nSecond 😊\nlong note',
        ]);
        expect(input.buildSections().first.lines.single, startsWith('$day: '));
        expect(
          input.buildTextContent(),
          isNot(contains(RegExp(r'\d{4}-\d{2}-\d{2}'))),
        );
      });
    }

    testWidgets('keeps notes out unless they were chosen', (tester) async {
      final input = await _export(tester, <MoodMedicineEntry>[
        _entry('2026-12-05', 2, note: 'Private words'),
      ]);

      expect(input.buildTextContent(), isNot(contains('Private words')));
    });
  });

  group('report files', () {
    Future<MoodMedicineReportInput> sample(
      WidgetTester tester,
      String language, {
      int count = 4,
      List<String> activities = const <String>[_music],
      String? note,
    }) => _export(
      tester,
      <MoodMedicineEntry>[
        for (var i = 0; i < count; i++)
          _entry(
            '2026-12-05',
            const <int>[1, 5, 5, 1][i % 4],
            hour: i,
            activities: activities,
            note: note,
          ),
      ],
      language: language,
      includeNotes: note != null,
    );

    for (final language in <String>['en', 'he', 'ar']) {
      testWidgets('PNG has the logo and graph in place in $language', (
        tester,
      ) async {
        final input = await sample(tester, language);
        final image = await _renderPng(tester, input);

        // The logo is the only thing beside the title and dates.
        final isRtl = language != 'en';
        final corner = isRtl
            ? const Rect.fromLTRB(62, 62, 202, 182)
            : const Rect.fromLTRB(998, 62, 1138, 182);
        final gap = isRtl
            ? const Rect.fromLTRB(202, 62, 224, 182)
            : const Rect.fromLTRB(976, 62, 998, 182);
        const logoPink = Color(0xFFE2CDE2);
        expect(image.count(corner, logoPink, tolerance: 12), greaterThan(300));
        expect(image.isBlank(gap), isTrue);

        const everything = Rect.fromLTRB(62, 200, 1138, 760);
        expect(
          image.count(everything, AppColors.accentPrimary),
          greaterThan(3000),
        );
        final music = MoodMedicineContent.activityColors[_music]!;
        expect(image.count(everything, music), greaterThan(4 * 17 * 50));

        const messageArea = Rect.fromLTRB(62, 756, 1138, 778);
        expect(
          image.count(messageArea, const Color(0xFF352C22)),
          greaterThan(300),
        );
      });
    }

    testWidgets('PNG names the top of the scale above the bottom', (
      tester,
    ) async {
      final image = await _renderPng(tester, await sample(tester, 'en'));
      // The test font draws every letter as a box, so "Very good" has more ink.
      const muted = Color(0xFF625A50);
      final top = image.count(const Rect.fromLTRB(62, 200, 200, 280), muted);
      final bottom = image.count(const Rect.fromLTRB(62, 520, 200, 600), muted);
      expect(bottom, greaterThan(0));
      expect(top, greaterThan(bottom));
    });

    for (final language in <String>['en', 'he', 'ar']) {
      testWidgets('PDF has the logo and graph in place in $language', (
        tester,
      ) async {
        final pdf = _PdfContent(
          await _renderPdf(tester, await sample(tester, language)),
        );

        expect(pdf.logoLeft, language == 'en' ? greaterThan(400) : 36);
        expect(pdf.pointCount, 4);
        expect(pdf.hasCurve, isTrue);
        expect(
          pdf.fills(MoodMedicineContent.activityColors[_music]!),
          4 + 1,
          reason: 'one mark per check-in and one in the legend',
        );
      });
    }

    testWidgets('PDF writes the scale, legend and messages of the PNG', (
      tester,
    ) async {
      final few = await sample(tester, 'en', count: 2);
      final text = _PdfContent(await _renderPdf(tester, few));

      expect(text.topOf('Verygood'), greaterThan(text.topOf('Verylow') + 100));
      expect(text.text, contains('December1,2026toDecember27,2026'));
      final legendAndMessages = 'Music${few.messages.join()}'.replaceAll(
        ' ',
        '',
      );
      expect(text.text, contains(legendAndMessages));
      expect(text.pointCount, 2);
      expect(text.hasCurve, isFalse);

      final empty = await sample(tester, 'en', count: 0);
      final emptyPdf = _PdfContent(await _renderPdf(tester, empty));
      expect(
        emptyPdf.text,
        contains(empty.messages.join().replaceAll(' ', '')),
      );
      expect(emptyPdf.pointCount, 0);
      expect(emptyPdf.logoLeft, greaterThan(400));
    });

    testWidgets('PDF never prints an emoji part without a glyph', (
      tester,
    ) async {
      final pdf = _PdfContent(
        await _renderPdf(
          tester,
          await sample(tester, 'en', note: 'a 🌿😊 ❤️ 👍🏽 1️⃣ 👩‍👧 z'),
        ),
      );

      expect(pdf.text, contains('a🌿😊❤👍1👩👧z'));
    });

    testWidgets('PDF exports whatever the length of an activity name', (
      tester,
    ) async {
      final input = await sample(tester, 'en');
      final graph = input.graph!;
      final pdf = await _renderPdf(
        tester,
        MoodMedicineReportInput(
          title: input.title,
          dateRangeLabel: input.dateRangeLabel,
          labels: input.labels,
          days: input.days,
          graph: MoodMedicineReportGraph(
            points: graph.points,
            activities: <MoodMedicineReportGraphActivity>[
              MoodMedicineReportGraphActivity(
                label: 'Long name ' * 800,
                color: graph.activities.single.color,
              ),
            ],
            lineColor: graph.lineColor,
            gridColor: graph.gridColor,
            pointCenterColor: graph.pointCenterColor,
          ),
        ),
      );
      expect(_PdfContent(pdf).pointCount, 4);
    });

    testWidgets('PNG draws one check-in, and nothing without check-ins', (
      tester,
    ) async {
      const everything = Rect.fromLTRB(62, 200, 1138, 760);
      final one = await _renderPng(
        tester,
        await sample(tester, 'he', count: 1),
      );
      expect(
        one.count(everything, AppColors.accentPrimary),
        inInclusiveRange(100, 500),
      );
      final none = await _renderPng(
        tester,
        await sample(tester, 'he', count: 0),
      );
      expect(none.count(everything, AppColors.accentPrimary), 0);
    });

    testWidgets('PNG wraps a legend that is wider than the page', (
      tester,
    ) async {
      final few = await sample(tester, 'ar');
      final many = await sample(
        tester,
        'ar',
        activities: MoodMedicineContent.defaultActivityIds,
      );

      final image = await _renderPng(tester, many);
      for (final color in MoodMedicineContent.activityColors.values) {
        expect(
          image.count(const Rect.fromLTRB(62, 680, 1138, 860), color),
          greaterThan(100),
        );
      }
      expect((await _renderPng(tester, few)).image.width, image.image.width);
    });

    testWidgets('PDF has the emoji font only when an emoji needs it', (
      tester,
    ) async {
      for (final language in <String>['en', 'he', 'ar']) {
        final emoji = await _renderPdf(
          tester,
          await sample(
            tester,
            language,
            activities: <String>['garden'],
            note: 'Good walk 🌿😊 ❤️ 👍🏽',
          ),
        );
        expect(latin1.decode(emoji), contains('NotoEmoji'));
        final plain = await _renderPdf(tester, await sample(tester, language));
        expect(latin1.decode(plain), isNot(contains('NotoEmoji')));
        final empty = await _renderPdf(
          tester,
          await sample(tester, language, count: 0),
        );
        expect(latin1.decode(empty.sublist(0, 4)), '%PDF');
      }
    });

    testWidgets('PDF continues long notes on more pages', (tester) async {
      final input = await sample(
        tester,
        'he',
        note: List<String>.filled(2000, 'מילה').join(' '),
      );
      final pdf = await _renderPdf(tester, input);

      expect(
        RegExp(r'/Type/Page\b').allMatches(latin1.decode(pdf)).length,
        greaterThan(3),
      );
      await tester.runAsync(
        () => expectLater(
          const MoodMedicinePngReportRenderer(
            maxImageHeight: 3000,
          ).render(input),
          throwsA(isA<MoodMedicinePngReportTooLargeException>()),
        ),
      );
    });
  });
}

Future<Uint8List> _renderPdf(
  WidgetTester tester,
  MoodMedicineReportInput input,
) async => (await tester.runAsync(
  () => const MoodMedicinePdfReportRenderer().render(input),
))!;

Future<_Raster> _renderPng(
  WidgetTester tester,
  MoodMedicineReportInput input,
) async => (await tester.runAsync(() async {
  final bytes = await const MoodMedicinePngReportRenderer().render(input);
  final codec = await ui.instantiateImageCodec(bytes);
  final image = (await codec.getNextFrame()).image;
  return _Raster(image, (await image.toByteData())!);
}))!;

/// What the PDF draws, decoded from its own drawing commands.
class _PdfContent {
  _PdfContent(Uint8List bytes) {
    final document = latin1.decode(bytes);
    final fonts = RegExp(
      r'/Type0/Name(/F\d+)',
    ).allMatches(document).map((match) => match[1]!).toList();
    final maps = <Map<String, String>>[];
    for (final match in RegExp('stream\r?\n').allMatches(document)) {
      if (document.startsWith('end', match.start - 3)) continue;
      final List<int> data;
      try {
        data = zlib.decode(
          bytes.sublist(match.end, document.indexOf('endstream', match.end)),
        );
      } on FormatException {
        continue;
      }
      final stream = latin1.decode(data);
      if (stream.contains('begincmap')) {
        maps.add(<String, String>{
          for (final entry in RegExp(
            r'^<(\w{4})> <(\w+)>$',
            multiLine: true,
          ).allMatches(stream.split('beginbfchar').last))
            entry[1]!.toLowerCase(): String.fromCharCode(
              int.parse(entry[2]!, radix: 16),
            ),
        });
      } else if (stream.startsWith('0 Tr')) {
        _pages.add(stream);
      }
    }
    _fonts = Map<String, Map<String, String>>.fromIterables(fonts, maps);
  }

  final List<String> _pages = <String>[];
  late final Map<String, Map<String, String>> _fonts;

  static final RegExp _glyphs = RegExp(r'(/F\d+) \S+ Tf [^\[]*\[<(\w+)>\]TJ');

  /// All drawn characters. The PDF moves between words instead of printing
  /// spaces.
  late final String text = _decode(_pages.join());

  String _decode(String commands) => <String>[
    for (final run in _glyphs.allMatches(commands))
      for (var i = 0; i < run[2]!.length; i += 4)
        _fonts[run[1]]![run[2]!.substring(i, i + 4)]!,
  ].where((character) => character != '\u200B').join();

  /// The height of a scale name inside the graph.
  double topOf(String label) {
    for (final part in _pages.first.split(' Q q ')) {
      if (_decode(part) != label) continue;
      final moves = RegExp(r'1 0 0 1 \S+ (\S+) cm').allMatches(part);
      return moves.fold(0, (sum, move) => sum + double.parse(move[1]!));
    }
    fail('$label is not on the first page');
  }

  double get logoLeft =>
      36 +
      double.parse(
        RegExp(r'(\S+) \S+ cm /I\d+ Do').firstMatch(_pages.first)![1]!,
      );

  /// How many rectangles have [color].
  int fills(Color color) => RegExp(
    '${_rgb(color)} rg (\\S+ ){4}re f|(\\S+ ){4}re ${_rgb(color)} rg f',
  ).allMatches(_pages.first).length;

  static String _rgb(Color color) => <double>[
    color.r,
    color.g,
    color.b,
  ].map((value) => double.parse(value.toStringAsFixed(5))).join(' ');

  /// Points are the only shapes filled with the line's color.
  int get pointCount => RegExp(r' f\b')
      .allMatches(
        _afterLineColor('rg').split(_rgb(AppColors.surfaceRaised)).first,
      )
      .length;

  bool get hasCurve => _afterLineColor('RG').contains(RegExp(r' c .*? S'));

  String _afterLineColor(String operator) {
    final parts = _pages.first.split(
      '${_rgb(AppColors.accentPrimary)} $operator',
    );
    return parts.length < 2 ? '' : parts[1];
  }
}

class _Raster {
  _Raster(this.image, this.pixels);

  final ui.Image image;
  final ByteData pixels;

  Iterable<int> _values(Rect area) sync* {
    for (var y = area.top.toInt(); y < area.bottom; y++) {
      for (var x = area.left.toInt(); x < area.right; x++) {
        yield pixels.getUint32((y * image.width + x) * 4) >> 8;
      }
    }
  }

  bool isBlank(Rect area) => _values(area).every((rgb) => rgb == 0xfdfbf7);

  int count(Rect area, Color color, {int tolerance = 1}) {
    final wanted = color.toARGB32();
    return _values(area).where((rgb) {
      for (final shift in const <int>[0, 8, 16]) {
        final difference = (rgb >> shift & 0xff) - (wanted >> shift & 0xff);
        if (difference.abs() > tolerance) return false;
      }
      return true;
    }).length;
  }
}
