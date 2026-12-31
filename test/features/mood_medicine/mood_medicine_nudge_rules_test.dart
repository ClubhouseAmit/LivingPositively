import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_nudge_models.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_nudge_rules.dart';

import 'mood_medicine_test_entries.dart';

MoodMedicineNudge? _met(List<(String, int)> checkIns) =>
    MoodMedicineNudgeRules.ruleMet(<MoodMedicineEntry>[
      for (final (int index, (String day, int mood)) in checkIns.indexed)
        entryOn(day, mood, order: index),
    ]);

void main() {
  group('recent low rule', () {
    for (final (String name, List<(String, int)> checkIns, bool met)
        in <(String, List<(String, int)>, bool)>[
          (
            'AC-PM5.1 three low days',
            <(String, int)>[
              ('2026-12-07', 2),
              ('2026-12-08', 1),
              ('2026-12-09', 2),
            ],
            true,
          ),
          (
            'AC-PM5.2 falling over two days',
            <(String, int)>[
              ('2026-12-07', 4),
              ('2026-12-08', 3),
              ('2026-12-08', 2),
            ],
            true,
          ),
          (
            'AC-PM5.3 one day only',
            <(String, int)>[
              ('2026-12-07', 1),
              ('2026-12-07', 1),
              ('2026-12-07', 1),
            ],
            false,
          ),
          (
            'AC-PM5.4 equal is not falling',
            <(String, int)>[
              ('2026-12-07', 4),
              ('2026-12-08', 3),
              ('2026-12-09', 3),
            ],
            false,
          ),
          (
            'AC-PM5.4 a 3 between low days',
            <(String, int)>[
              ('2026-12-07', 2),
              ('2026-12-08', 3),
              ('2026-12-09', 2),
            ],
            false,
          ),
          (
            'AC-PM5.5 only two check-ins',
            <(String, int)>[('2026-12-07', 1), ('2026-12-08', 1)],
            false,
          ),
          (
            'only the last three count',
            <(String, int)>[
              ('2026-12-05', 1),
              ('2026-12-07', 1),
              ('2026-12-08', 1),
              ('2026-12-09', 4),
            ],
            false,
          ),
        ]) {
      test(name, () {
        expect(_met(checkIns), met ? MoodMedicineNudge.recentLow : isNull);
      });
    }

    test('uses the time of each check-in, not the saved order', () {
      expect(
        MoodMedicineNudgeRules.ruleMet(<MoodMedicineEntry>[
          entryOn('2026-12-08', 3),
          entryOn('2026-12-07', 4),
          entryOn('2026-12-09', 2),
        ]),
        MoodMedicineNudge.recentLow,
      );
    });

    test('ignores a check-in dated in the future by a wrong clock', () {
      expect(
        MoodMedicineNudgeRules.ruleMet(<MoodMedicineEntry>[
          entryOn('2027-02-01', 5),
          entryOn('2026-12-01', 2),
          entryOn('2026-12-08', 2),
          entryOn('2026-12-15', 2),
          entryOn('2026-12-16', 2),
        ]),
        MoodMedicineNudge.prolongedLow,
      );
    });

    test('is not met without check-ins', () {
      expect(_met(<(String, int)>[]), isNull);
    });
  });

  group('prolonged low rule', () {
    test('AC-PM6.1 appears after more than 14 days', () {
      expect(
        _met(<(String, int)>[
          ('2026-12-01', 2),
          ('2026-12-08', 2),
          ('2026-12-15', 2),
          ('2026-12-16', 2),
        ]),
        MoodMedicineNudge.prolongedLow,
      );
    });

    test('AC-PM6.2 does not appear at exactly 14 days', () {
      expect(
        _met(<(String, int)>[
          ('2026-12-01', 2),
          ('2026-12-08', 2),
          ('2026-12-15', 2),
        ]),
        MoodMedicineNudge.recentLow,
      );
    });

    test('AC-PM6.3 a 3 ends the run', () {
      expect(
        _met(<(String, int)>[
          ('2026-12-01', 2),
          ('2026-12-08', 2),
          ('2026-12-10', 3),
          ('2026-12-15', 2),
          ('2026-12-16', 2),
        ]),
        isNull,
      );
    });

    test('AC-PM6.4 a gap of more than 7 days ends the run', () {
      expect(
        _met(<(String, int)>[
          ('2026-12-01', 1),
          ('2026-12-02', 1),
          ('2026-12-20', 1),
        ]),
        MoodMedicineNudge.recentLow,
      );
      expect(
        _met(<(String, int)>[
          ('2026-12-01', 1),
          ('2026-12-08', 1),
          ('2026-12-16', 1),
          ('2026-12-17', 1),
        ]),
        MoodMedicineNudge.recentLow,
      );
    });

    test('needs the saved check-in itself to be low', () {
      expect(
        _met(<(String, int)>[
          ('2026-12-01', 2),
          ('2026-12-08', 2),
          ('2026-12-15', 2),
          ('2026-12-16', 3),
        ]),
        isNull,
      );
    });
  });

  group('intervals', () {
    MoodMedicineNudgeDays shown(MoodMedicineNudge nudge, String day) =>
        MoodMedicineNudgeDays(<MoodMedicineNudge, String>{nudge: day});

    test('AC-PM7.1 the recent card waits 7 days', () {
      final MoodMedicineNudgeDays days = shown(
        MoodMedicineNudge.recentLow,
        '2027-01-01',
      );
      bool due(String today) => MoodMedicineNudgeRules.isDue(
        MoodMedicineNudge.recentLow,
        days,
        today,
      );
      expect(due('2027-01-01'), isFalse);
      expect(due('2027-01-07'), isFalse);
      expect(due('2027-01-08'), isTrue);
    });

    test('AC-PM7.6 the prolonged card waits 14 days', () {
      final MoodMedicineNudgeDays days = shown(
        MoodMedicineNudge.prolongedLow,
        '2026-12-16',
      );
      bool due(String today) => MoodMedicineNudgeRules.isDue(
        MoodMedicineNudge.prolongedLow,
        days,
        today,
      );
      expect(due('2026-12-17'), isFalse);
      expect(due('2026-12-29'), isFalse);
      expect(due('2026-12-30'), isTrue);
    });

    test('AC-PM7.7 a recent card does not delay the prolonged one', () {
      expect(
        MoodMedicineNudgeRules.isDue(
          MoodMedicineNudge.prolongedLow,
          shown(MoodMedicineNudge.recentLow, '2026-12-14'),
          '2026-12-16',
        ),
        isTrue,
      );
    });

    test('AC-PM7.8 a prolonged card delays the recent one by 7 days', () {
      final MoodMedicineNudgeDays days = shown(
        MoodMedicineNudge.prolongedLow,
        '2026-12-16',
      );
      bool due(String today) => MoodMedicineNudgeRules.isDue(
        MoodMedicineNudge.recentLow,
        days,
        today,
      );
      expect(due('2026-12-19'), isFalse);
      expect(due('2026-12-23'), isTrue);
    });

    test('a date from a wrong device clock does not silence the card', () {
      bool due(String today) => MoodMedicineNudgeRules.isDue(
        MoodMedicineNudge.recentLow,
        shown(MoodMedicineNudge.recentLow, '2030-01-01'),
        today,
      );
      expect(due('2026-12-16'), isTrue);
      expect(due('2029-12-31'), isFalse);
    });

    test('counts calendar days across a daylight saving change', () {
      expect(
        MoodMedicineNudgeRules.daysBetween('2026-03-26', '2026-04-02'),
        7,
      );
    });
  });

  group('stored days', () {
    test('survive encoding', () {
      final MoodMedicineNudgeDays days = MoodMedicineNudgeDays.decode(
        MoodMedicineNudgeDays(const <MoodMedicineNudge, String>{})
            .withShown(MoodMedicineNudge.recentLow, '2026-12-01')
            .withShown(MoodMedicineNudge.prolongedLow, '2026-12-16')
            .encode(),
      );
      expect(days.shownOn(MoodMedicineNudge.recentLow), '2026-12-01');
      expect(days.shownOn(MoodMedicineNudge.prolongedLow), '2026-12-16');
    });

    for (final String raw in <String>[
      '',
      '{broken',
      '[]',
      '{"recentLow":5}',
      '{"recentLow":"yesterday"}',
    ]) {
      test('treat "$raw" as never shown', () {
        expect(
          MoodMedicineNudgeDays.decode(
            raw,
          ).shownOn(MoodMedicineNudge.recentLow),
          isNull,
        );
      });
    }
  });
}
