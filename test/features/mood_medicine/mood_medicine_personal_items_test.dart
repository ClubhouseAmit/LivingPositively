import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_store.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_emotions.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/l10n/app_localizations_ar.dart';
import 'package:mazilon/l10n/app_localizations_en.dart';
import 'package:mazilon/l10n/app_localizations_he.dart';

import '../../../test_support/contract_persistent_memory_service.dart';
import 'mood_medicine_page_harness.dart';

/// Written by the version on main before personal looks and emotions existed.
const String _savedByPreviousVersion =
    '{"version":1,"hiddenDefaultActivityIds":["music"],'
    '"customActivities":[{"id":"garden","label":"Garden"}],'
    '"entries":[{"id":"e1","occurredAtUtc":"2026-08-28T09:00:00.000Z",'
    '"localDayKey":"2026-08-28","mood":4,"emotionIds":["calm","lonely"],'
    '"activityIds":["garden","old"],"note":"synthetic",'
    '"customActivityLabelSnapshots":{"garden":"Garden","old":"Old"}}]}';

ContractPersistentMemoryService _memory([String? snapshot]) =>
    ContractPersistentMemoryService(
      initialValues: <String, Object?>{
        MoodMedicineStore.snapshotKey: ?snapshot,
      },
    );

Future<MoodMedicineViewModel> _loaded(
  ContractPersistentMemoryService memory, {
  String idPrefix = 'id',
}) async {
  final MoodMedicineViewModel viewModel = moodViewModel(
    memory: memory,
    idPrefix: idPrefix,
  );
  addTearDown(viewModel.dispose);
  await viewModel.load();
  return viewModel;
}

void main() {
  group('saved data', () {
    test('from the previous version opens unchanged', () {
      final MoodMedicineSnapshot snapshot = MoodMedicineSnapshot.decode(
        _savedByPreviousVersion,
      );
      final MoodMedicineCustomActivity garden =
          snapshot.customActivities.single;
      expect(garden.icon, isNull);
      expect(garden.color, MoodMedicineActivityColor.grey);
      expect(garden.isHidden, isFalse);
      expect(snapshot.entries.single.note, 'synthetic');
      expect(snapshot.listedEmotionIds, moodMedicineDefaultEmotionIds);
      expect(
        jsonDecode(snapshot.encode()),
        jsonDecode(_savedByPreviousVersion),
      );
    });

    test('falls back to the default for an unknown icon or color', () {
      final MoodMedicineSnapshot snapshot = MoodMedicineSnapshot.decode(
        _savedByPreviousVersion.replaceFirst(
          '"label":"Garden"',
          '"label":"Garden","icon":"🚀","color":"teal"',
        ),
      );
      expect(snapshot.customActivities.single.icon, isNull);
      expect(
        snapshot.customActivities.single.color,
        MoodMedicineActivityColor.grey,
      );
    });

    for (final String broken in <String>[
      '"customEmotions":{}',
      '"customEmotions":[{"id":"x"}]',
      '"customEmotions":[{"id":"calm","label":"Mine"}]',
      '"customEmotions":[{"id":"x","label":"A"},{"id":"x","label":"B"}]',
      '"customEmotions":[{"id":"x","label":"A","hidden":"yes"}]',
      '"addedEmotionIds":"joyful"',
    ]) {
      test('rejects $broken instead of dropping it', () {
        expect(
          () => MoodMedicineSnapshot.decode(
            _savedByPreviousVersion.replaceFirst(
              '"version":1,',
              '"version":1,$broken,',
            ),
          ),
          throwsA(isA<MoodMedicineSnapshotDecodeException>()),
        );
      });
    }

    test('best-effort parsers keep the new fields', () {
      final MoodMedicineCustomActivity activity = MoodMedicineCustomActivity(
        id: 'a',
        label: 'Nature',
        icon: '🌳',
        color: MoodMedicineActivityColor.green,
        isHidden: true,
      );
      expect(
        MoodMedicineCustomActivity.fromJson(activity.toJson())!.toJson(),
        activity.toJson(),
      );
      expect(MoodMedicineCustomActivity.fromJson('Nature'), isNull);
      expect(
        MoodMedicineCustomActivity.fromJson(<String, Object>{'id': 'a'}),
        isNull,
      );
      expect(
        MoodMedicineCustomActivity.fromJson(<String, Object>{
          'id': 'music',
          'label': 'Mine',
        }),
        isNull,
      );
      final MoodMedicineEntry entry = MoodMedicineEntry(
        id: 'e',
        occurredAtUtc: DateTime.utc(2026, 8, 28),
        localDayKey: '2026-08-28',
        mood: 3,
        emotionIds: const <String>['x'],
        customEmotionLabelSnapshots: const <String, String>{'x': 'Homesick'},
      );
      expect(
        MoodMedicineEntry.fromJson(entry.toJson())!.customEmotionLabelSnapshots,
        <String, String>{'x': 'Homesick'},
      );
    });

    test('needs a name for a personal emotion', () {
      expect(
        () => MoodMedicineCustomEmotion(id: 'x', label: ' '),
        throwsArgumentError,
      );
    });
  });

  group('personal activities', () {
    test('keep their look and hidden state after a restart', () async {
      final ContractPersistentMemoryService memory = _memory();
      final MoodMedicineViewModel viewModel = await _loaded(memory);
      final MoodMedicineCustomActivity nature = (await viewModel
          .addCustomActivity(
            'Nature',
            icon: '🌳',
            color: MoodMedicineActivityColor.green,
          ))!;
      await viewModel.setCustomActivityHidden(nature.id, hidden: true);
      MoodMedicineCustomActivity stored = (await storedSnapshot(memory))
          .customActivities
          .single;
      expect(stored.isHidden, isTrue);

      await viewModel.setCustomActivityHidden(nature.id, hidden: false);
      stored = (await storedSnapshot(memory)).customActivities.single;
      expect(stored.label, 'Nature');
      expect(stored.icon, '🌳');
      expect(stored.color, MoodMedicineActivityColor.green);
      expect(stored.isHidden, isFalse);
    });

    test('can go back to the heart and grey', () async {
      final ContractPersistentMemoryService memory = _memory();
      final MoodMedicineViewModel viewModel = await _loaded(memory);
      final MoodMedicineCustomActivity nature = (await viewModel
          .addCustomActivity(
            'Nature',
            icon: '🌳',
            color: MoodMedicineActivityColor.green,
          ))!;
      expect(await viewModel.editCustomActivity(nature.id, 'Nature'), isTrue);
      expect(
        (await storedSnapshot(memory)).customActivities.single.toJson(),
        <String, Object>{'id': nature.id, 'label': 'Nature'},
      );
    });

    test('keep the previous look when a save fails, until retry', () async {
      final ContractPersistentMemoryService memory = _memory(
        _savedByPreviousVersion,
      );
      final MoodMedicineViewModel viewModel = await _loaded(memory);
      memory.onPersist = (_, _, _) => throw StateError('offline');
      expect(
        await viewModel.editCustomActivity(
          'garden',
          'Garden',
          color: MoodMedicineActivityColor.red,
        ),
        isFalse,
      );
      expect(
        viewModel.readyState!.snapshot.customActivityForId('garden')!.color,
        MoodMedicineActivityColor.grey,
      );
      // A blocked write must not be replaced by another change.
      expect(await viewModel.addCustomActivity('Other'), isNull);
      expect(await viewModel.deleteCustomActivity('garden'), isFalse);
      expect(await viewModel.setEmotionListed('calm', listed: false), isFalse);
      expect(await viewModel.addCustomEmotion('Other'), isFalse);

      memory.onPersist = null;
      expect(await viewModel.retryLastWrite(), isTrue);
      expect(
        viewModel.readyState!.snapshot.customActivityForId('garden')!.color,
        MoodMedicineActivityColor.red,
      );
    });

    test('hidden while selected are not saved, and history stays', () async {
      final ContractPersistentMemoryService memory = _memory(
        _savedByPreviousVersion,
      );
      final MoodMedicineViewModel viewModel = await _loaded(memory);
      viewModel
        ..selectMood(3)
        ..toggleActivity('garden');
      expect(viewModel.readyState!.checkInForm.activityIds, <String>{'garden'});

      await viewModel.setCustomActivityHidden('garden', hidden: true);
      expect(viewModel.readyState!.checkInForm.activityIds, isEmpty);
      viewModel.toggleActivity('garden');
      expect(await viewModel.saveCheckIn(), isTrue);

      final MoodMedicineSnapshot stored = await storedSnapshot(memory);
      expect(stored.entries.last.activityIds, isEmpty);
      expect(stored.entries.first.activityIds, <String>['garden', 'old']);
      expect(
        viewModel.readyState!.dashboard.activityLabelForRange('garden'),
        'Garden',
      );
    });

    test('unknown ids and blank names are refused', () async {
      final MoodMedicineViewModel viewModel = await _loaded(_memory());
      expect(await viewModel.editCustomActivity('nope', 'Name'), isFalse);
      expect(await viewModel.deleteCustomActivity('nope'), isFalse);
      expect(await viewModel.renameCustomEmotion('nope', 'Name'), isFalse);
      expect(await viewModel.deleteCustomEmotion('nope'), isFalse);
      expect(() => viewModel.addCustomActivity(' '), throwsArgumentError);
      expect(() => viewModel.addCustomEmotion(' '), throwsArgumentError);
    });
  });

  group('emotions', () {
    test('start as the ten current ones, with 24 more to add', () async {
      final MoodMedicineViewModel viewModel = await _loaded(_memory());
      expect(
        viewModel.readyState!.snapshot.listedEmotionIds,
        moodMedicineDefaultEmotionIds,
      );
      expect(moodMedicineDefaultEmotionIds, hasLength(10));
      expect(moodMedicineAdditionalEmotionIds, hasLength(24));
      for (final l10n in [
        AppLocalizationsEn(),
        AppLocalizationsHe(),
        AppLocalizationsAr(),
      ]) {
        final Map<String, String> labels = MoodMedicineEmotions.labels(l10n);
        expect(labels.keys, <String>[
          ...moodMedicineDefaultEmotionIds,
          ...moodMedicineAdditionalEmotionIds,
        ]);
        expect(labels.values.toSet(), hasLength(34));
      }
    });

    test('keep the documented order after adding and hiding', () async {
      final ContractPersistentMemoryService memory = _memory();
      final MoodMedicineViewModel viewModel = await _loaded(memory);
      await viewModel.addCustomEmotion('Homesick');
      await viewModel.setEmotionListed('curious', listed: true);
      await viewModel.setEmotionListed('joyful', listed: true);
      await viewModel.setEmotionListed('lonely', listed: false);
      expect((await storedSnapshot(memory)).listedEmotionIds, <String>[
        ...moodMedicineDefaultEmotionIds.where((String id) => id != 'lonely'),
        'joyful',
        'curious',
        'id-1',
      ]);

      await viewModel.setEmotionListed('lonely', listed: true);
      await viewModel.setEmotionListed('curious', listed: false);
      expect((await storedSnapshot(memory)).listedEmotionIds, <String>[
        ...moodMedicineDefaultEmotionIds,
        'joyful',
        'id-1',
      ]);
      expect(viewModel.readyState!.checkInForm.emotionIds, isEmpty);
    });

    test('hidden while selected are not saved, and history stays', () async {
      final ContractPersistentMemoryService memory = _memory(
        _savedByPreviousVersion,
      );
      final MoodMedicineViewModel viewModel = await _loaded(memory);
      viewModel
        ..selectMood(3)
        ..toggleEmotion('lonely')
        ..toggleEmotion('sad')
        ..toggleEmotion('curious');
      expect(viewModel.readyState!.checkInForm.emotionIds, <String>{
        'lonely',
        'sad',
      });
      await viewModel.setEmotionListed('lonely', listed: false);
      expect(await viewModel.saveCheckIn(), isTrue);
      final MoodMedicineSnapshot stored = await storedSnapshot(memory);
      expect(stored.entries.last.emotionIds, <String>['sad']);
      expect(stored.entries.first.emotionIds, <String>['calm', 'lonely']);
    });

    test('keep the name they had in each saved check-in', () async {
      final ContractPersistentMemoryService memory = _memory(
        _savedByPreviousVersion,
      );
      final MoodMedicineViewModel viewModel = await _loaded(memory);
      await viewModel.addCustomEmotion('Homesick');
      viewModel
        ..selectMood(2)
        ..toggleEmotion('id-1');
      expect(await viewModel.saveCheckIn(), isTrue);
      expect(
        await viewModel.renameCustomEmotion('id-1', 'Missing home'),
        isTrue,
      );
      expect(
        viewModel.readyState!.snapshot.customEmotions.single.label,
        'Missing home',
      );
      expect(await viewModel.deleteCustomEmotion('id-1'), isTrue);

      final MoodMedicineViewModel reopened = await _loaded(
        memory,
        idPrefix: 'reopened',
      );
      final MoodMedicineSnapshot snapshot = reopened.readyState!.snapshot;
      expect(snapshot.entries, hasLength(2));
      expect(snapshot.customEmotions, isEmpty);
      expect(
        snapshot.entries.last.customEmotionLabelSnapshots,
        <String, String>{'id-1': 'Homesick'},
      );
    });

    test('are gone after the stored snapshot is cleared', () async {
      final ContractPersistentMemoryService memory = _memory();
      final MoodMedicineViewModel viewModel = await _loaded(memory);
      await viewModel.addCustomEmotion('Homesick');
      await viewModel.setEmotionListed('calm', listed: false);
      expect(memory.store.keys, <String>[MoodMedicineStore.snapshotKey]);
      await memory.reset();
      expect(
        (await _loaded(memory)).readyState!.snapshot.listedEmotionIds,
        moodMedicineDefaultEmotionIds,
      );
    });

    test('refuse blank and duplicate names in the current language', () {
      final MoodMedicineSnapshot snapshot = MoodMedicineSnapshot(
        customEmotions: <MoodMedicineCustomEmotion>[
          MoodMedicineCustomEmotion(id: 'x', label: 'Homesick', isHidden: true),
        ],
      );
      MoodMedicineEmotionNameError? check(String name, {String? renamedId}) =>
          MoodMedicineEmotions.validateName(
            name,
            l10n: AppLocalizationsEn(),
            snapshot: snapshot,
            renamedId: renamedId,
          );
      expect(check('  '), MoodMedicineEmotionNameError.empty);
      for (final String name in <String>[' calm ', 'CURIOUS', 'homesick']) {
        expect(check(name), MoodMedicineEmotionNameError.duplicate);
      }
      expect(check('Homesick', renamedId: 'x'), isNull);
      expect(check('Calm', renamedId: 'x'), isNotNull);
      expect(
        MoodMedicineEmotions.validateName(
          'שמח',
          l10n: AppLocalizationsHe(),
          snapshot: snapshot,
        ),
        isNull,
      );
    });
  });
}
