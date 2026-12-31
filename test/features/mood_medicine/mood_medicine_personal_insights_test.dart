import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_content.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_personal_insights.dart';

import 'mood_medicine_test_entries.dart';

const Map<String, String> _labels = <String, String>{
  'physical_activity': 'Movement',
  'music': 'Music',
  'laughter': 'Laughter',
  'nourishing_meal': 'Meal',
  'restorative_sleep': 'Sleep',
};

MoodMedicinePersonalInsights _insights(List<MoodMedicineEntry> entries) =>
    MoodMedicinePersonalInsights.from(
      MoodMedicineSnapshot(entries: entries),
      defaultLabels: _labels,
    );

/// One check-in a day whose moods average [tenths] / 10 over 10 days.
List<MoodMedicineEntry> _tenDays(
  String firstDay,
  int tenths, {
  Iterable<String> activityIds = const <String>[],
}) {
  final int low = tenths ~/ 10;
  final int highDays = tenths % 10;
  final DateTime first = DateTime.parse(firstDay);
  return <MoodMedicineEntry>[
    for (var index = 0; index < 10; index++)
      entryOn(
        moodMedicineLocalDayKey(
          DateTime(first.year, first.month, first.day + index),
        ),
        index < highDays ? low + 1 : low,
        activityIds: activityIds,
      ),
  ];
}

void main() {
  const List<String> movement = <String>['physical_activity'];

  test('AC-PM1.1 needs 14 days', () {
    final MoodMedicinePersonalInsights insights = _insights(<MoodMedicineEntry>[
      ...dailyEntries('2026-11-01', 5, 5, activityIds: movement),
      ...dailyEntries('2026-11-06', 8, 2),
    ]);
    expect(insights.hasEnoughData, isFalse);
    expect(insights.activityLabels, isEmpty);
  });

  test('AC-PM1.2 needs 3 days with the activity', () {
    expect(
      _insights(<MoodMedicineEntry>[
        ...dailyEntries('2026-11-01', 3, 4, activityIds: movement),
        ...dailyEntries('2026-11-04', 11, 3),
      ]).activityLabels,
      <String>['Movement'],
    );
    expect(
      _insights(<MoodMedicineEntry>[
        ...dailyEntries('2026-11-01', 2, 4, activityIds: movement),
        ...dailyEntries('2026-11-03', 12, 3),
      ]).hasEnoughData,
      isFalse,
    );
  });

  test('needs 3 days without the activity', () {
    expect(
      _insights(<MoodMedicineEntry>[
        ...dailyEntries('2026-11-01', 12, 4, activityIds: movement),
        ...dailyEntries('2026-11-13', 2, 1),
      ]).hasEnoughData,
      isFalse,
    );
  });

  test('AC-PM1.4 keeps the 3 largest differences, largest first', () {
    final MoodMedicinePersonalInsights insights = _insights(<MoodMedicineEntry>[
      ...dailyEntries('2026-10-01', 10, 1),
      ...dailyEntries('2026-10-11', 3, 3, activityIds: <String>['laughter']),
      ...dailyEntries('2026-10-14', 3, 5, activityIds: <String>['music']),
      ...dailyEntries('2026-10-17', 3, 4, activityIds: <String>['music']),
      ...dailyEntries(
        '2026-10-20',
        4,
        4,
        activityIds: <String>['nourishing_meal'],
      ),
      ...dailyEntries('2026-10-24', 3, 5, activityIds: movement),
      ...dailyEntries(
        '2026-10-27',
        3,
        3,
        activityIds: <String>['restorative_sleep'],
      ),
    ]);
    expect(insights.activityLabels, <String>['Movement', 'Music', 'Meal']);
  });

  test('AC-PM1.5 names a deleted activity by its latest saved name', () {
    final MoodMedicinePersonalInsights insights = _insights(<MoodMedicineEntry>[
      ...dailyEntries(
        '2026-01-01',
        2,
        5,
        activityIds: <String>['custom-1'],
        customLabels: <String, String>{'custom-1': 'Pots'},
      ),
      ...dailyEntries(
        '2026-01-03',
        2,
        5,
        activityIds: <String>['custom-1'],
        customLabels: <String, String>{'custom-1': 'Pottery'},
      ),
      ...dailyEntries('2026-11-01', 10, 2),
    ]);
    expect(insights.activityLabels, <String>['Pottery']);
  });

  test('names a re-created activity once', () {
    expect(
      _insights(<MoodMedicineEntry>[
        for (final (String id, String first) in <(String, String)>[
          ('custom-1', '2026-01-01'),
          ('custom-2', '2026-02-01'),
        ])
          ...dailyEntries(
            first,
            3,
            5,
            activityIds: <String>[id],
            customLabels: <String, String>{id: 'Pottery'},
          ),
        ...dailyEntries('2026-11-01', 10, 2),
      ]).activityLabels,
      <String>['Pottery'],
    );
  });

  test('AC-PM2.1 shows a difference of 0.5 and not of 0.4', () {
    expect(
      _insights(<MoodMedicineEntry>[
        ..._tenDays('2026-10-01', 35, activityIds: movement),
        ..._tenDays('2026-10-11', 30),
      ]).activityLabels,
      <String>['Movement'],
    );
    final MoodMedicinePersonalInsights smaller = _insights(<MoodMedicineEntry>[
      ..._tenDays('2026-10-01', 34, activityIds: movement),
      ..._tenDays('2026-10-11', 30),
    ]);
    expect(smaller.hasEnoughData, isTrue);
    expect(smaller.activityLabels, isEmpty);
  });

  test('AC-PM2.1 a 0.5 difference survives rounding', () {
    // Exactly 1.8333... - 1.3333..., which doubles put a hair under 0.5.
    expect(
      _insights(<MoodMedicineEntry>[
        entryOn('2026-10-01', 1, activityIds: movement),
        entryOn('2026-10-02', 1, activityIds: movement),
        entryOn('2026-10-02', 2, order: 1, activityIds: movement),
        entryOn('2026-10-03', 3, activityIds: movement),
        for (var day = 10; day < 21; day++) ...<MoodMedicineEntry>[
          entryOn('2026-10-$day', 1),
          entryOn('2026-10-$day', 1, order: 1),
          entryOn('2026-10-$day', 2, order: 2),
        ],
      ]).activityLabels,
      <String>['Movement'],
    );
  });

  test('AC-PM2.2 never names an activity with a lower average', () {
    final MoodMedicinePersonalInsights insights = _insights(<MoodMedicineEntry>[
      ...dailyEntries('2026-10-01', 7, 1, activityIds: movement),
      ...dailyEntries('2026-10-08', 7, 5),
    ]);
    expect(insights.hasEnoughData, isTrue);
    expect(insights.activityLabels, isEmpty);
  });

  test('averages moods per day before comparing', () {
    // Ten 1s on one day must weigh as one day, not ten check-ins.
    expect(
      _insights(<MoodMedicineEntry>[
        ...dailyEntries('2026-10-01', 9, 4, activityIds: movement),
        for (var index = 0; index < 10; index++)
          entryOn('2026-10-10', 1, order: index, activityIds: movement),
        ...dailyEntries('2026-10-11', 10, 3),
      ]).activityLabels,
      <String>['Movement'],
    );
  });

  group('activity to try', () {
    String? next(MoodMedicineSnapshot snapshot) => moodMedicineActivityToTry(
      snapshot,
      orderedActivityIds: MoodMedicineContent.defaultActivityIds,
      today: '2026-12-31',
    );

    test('AC-PM3.3 skips recent and hidden activities', () {
      expect(
        next(
          MoodMedicineSnapshot(
            hiddenDefaultActivityIds: const <String>['restorative_sleep'],
            entries: <MoodMedicineEntry>[
              entryOn('2026-12-26', 3, activityIds: movement),
            ],
          ),
        ),
        MoodMedicineContent.nourishingMealId,
      );
    });

    test('offers an activity again 30 days after it was logged', () {
      MoodMedicineSnapshot logged(String day) => MoodMedicineSnapshot(
        entries: <MoodMedicineEntry>[entryOn(day, 3, activityIds: movement)],
      );
      expect(
        next(logged('2026-12-02')),
        MoodMedicineContent.restorativeSleepId,
      );
      expect(
        next(logged('2026-12-01')),
        MoodMedicineContent.physicalActivityId,
      );
    });

    test('AC-PM3.4 offers nothing when none is left', () {
      expect(
        next(
          MoodMedicineSnapshot(
            hiddenDefaultActivityIds: MoodMedicineContent.defaultActivityIds,
          ),
        ),
        isNull,
      );
    });
  });
}
