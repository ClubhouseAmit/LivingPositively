import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_activity_look.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_trend_chart.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_state.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/activity_icon.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/activity_manager.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/emotion_manager.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/manager_row.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:mazilon/util/async/app_theme.dart';

import '../../../test_support/contract_persistent_memory_service.dart';
import 'mood_medicine_page_harness.dart';

const Key _activityField = Key('moodMedicineActivityEditorField');
const Key _emotionField = Key('moodMedicineEmotionEditorField');

FilterChip _chip(WidgetTester tester, String key) =>
    tester.widget<FilterChip>(find.byKey(Key(key)));

Finder _row(String id) => find.byWidgetPredicate(
  (Widget w) => w is ManagerRow && w.key == ValueKey(id),
);

/// The name in the row with [id].
Finder _nameNode(String id) => find.descendant(
  of: _row(id),
  matching: find.byWidgetPredicate(
    (Widget w) => w is Semantics && w.container && w.properties.label == null,
  ),
);

/// The Hide, Restore or Add button of the row with [id].
Finder _action(WidgetTester tester, String id) => find.descendant(
  of: _row(id),
  matching: find.text(tester.widget<ManagerRow>(_row(id)).actionLabel),
);

Future<void> _addActivity(
  WidgetTester tester,
  String name, {
  String? icon,
  MoodMedicineActivityColor? color,
}) async {
  await tapVisible(tester, find.text('Add personal activity'));
  await tester.enterText(find.byKey(_activityField), name);
  if (icon != null) {
    await tapVisible(tester, find.byKey(Key('moodMedicineIcon$icon')));
  }
  if (color != null) {
    await tapVisible(tester, find.byKey(Key('moodMedicineColor${color.name}')));
  }
  await tapVisible(tester, find.text('Save activity'));
}

Future<void> _addEmotion(WidgetTester tester, String name) async {
  // The list builds lazily and this section is below 34 emotions.
  await tester.scrollUntilVisible(
    find.text('Add personal emotion'),
    400,
    scrollable: find
        .descendant(
          of: find.byType(EmotionManager),
          matching: find.byType(Scrollable),
        )
        .first,
  );
  await tapVisible(tester, find.text('Add personal emotion'));
  await tester.enterText(find.byKey(_emotionField), name);
  await tapVisible(tester, find.text('Save'));
}

Future<void> _closeManager(WidgetTester tester) async {
  Navigator.of(tester.element(find.byType(DraggableScrollableSheet))).pop();
  await tester.pumpAndSettle();
}

double _contrast(Color a, Color b) {
  final double la = a.computeLuminance();
  final double lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

void main() {
  // Created inside each test: futures made in setUp live outside the fake clock of
  // testWidgets and would never complete.
  late ContractPersistentMemoryService memory;
  late MoodMedicineViewModel viewModel;

  void testPage(String name, WidgetTesterCallback body) =>
      testWidgets(name, (WidgetTester tester) async {
        memory = ContractPersistentMemoryService();
        viewModel = moodViewModel(memory: memory);
        await body(tester);
      }, timeout: const Timeout(Duration(seconds: 30)));

  group('Manage activities', () {
    testPage('gives a personal activity an emoji and a color, and back', (
      WidgetTester tester,
    ) async {
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(tester, find.text('Manage activities'));
      await _addActivity(
        tester,
        'Nature',
        icon: '🌳',
        color: MoodMedicineActivityColor.green,
      );
      await _addActivity(tester, 'Plain');

      final ManagerRow row = tester.widget<ManagerRow>(_row('id-1'));
      expect(row.background, AppColorTokens.light.planSupportContainer);
      expect(
        find.descendant(of: _row('id-1'), matching: find.text('🌳')),
        findsOneWidget,
      );
      expect(tester.widget<ManagerRow>(_row('id-2')).background, isNull);

      await _closeManager(tester);
      final FilterChip nature = _chip(tester, 'moodMedicineActivityid-1');
      expect(nature.backgroundColor, AppColorTokens.light.planSupportContainer);
      expect((nature.avatar! as ActivityIcon).emoji, '🌳');
      final FilterChip plain = _chip(tester, 'moodMedicineActivityid-2');
      expect(plain.backgroundColor, isNull);
      expect((plain.avatar! as Icon).icon, Icons.favorite_outline);

      await tapVisible(tester, find.text('Manage activities'));
      await tapVisible(tester, find.byTooltip('Edit Nature'));
      await tapVisible(
        tester,
        find.byKey(const Key('moodMedicineIconDefault')),
      );
      await tapVisible(tester, find.byKey(const Key('moodMedicineColorgrey')));
      await tapVisible(tester, find.text('Save activity'));
      final MoodMedicineCustomActivity edited =
          viewModel.readyState!.snapshot.customActivities.first;
      expect(edited.icon, isNull);
      expect(edited.color, MoodMedicineActivityColor.grey);
    });

    testPage('changes nothing on Cancel and asks for a missing name', (
      WidgetTester tester,
    ) async {
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(tester, find.text('Manage activities'));
      await _addActivity(tester, '  ');
      expect(find.text('Enter an activity name.'), findsOneWidget);
      await tester.enterText(find.byKey(_activityField), 'Nature');
      await tapVisible(tester, find.text('Cancel'));
      expect(viewModel.readyState!.snapshot.customActivities, isEmpty);
    });

    testPage('hides, restores and deletes a personal activity', (
      WidgetTester tester,
    ) async {
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(tester, find.text('Manage activities'));
      await _addActivity(tester, 'Garden', icon: '🌿');
      await tapVisible(tester, _action(tester, 'id-1'));
      expect(find.text('Hidden activities'), findsOneWidget);
      expect(find.byTooltip('Edit Garden'), findsNothing);
      expect(find.byTooltip('Delete Garden'), findsOneWidget);
      expect(find.byKey(const Key('moodMedicineActivityid-1')), findsNothing);

      await tapVisible(tester, _action(tester, 'id-1'));
      expect(find.text('Hidden activities'), findsNothing);
      expect(
        (_chip(tester, 'moodMedicineActivityid-1').avatar! as ActivityIcon)
            .emoji,
        '🌿',
      );

      await tapVisible(tester, _action(tester, 'id-1'));
      await tapVisible(tester, find.byTooltip('Delete Garden'));
      await tapVisible(tester, find.text('Cancel'));
      expect(_row('id-1'), findsOneWidget);
      await tapVisible(tester, find.byTooltip('Delete Garden'));
      await tapVisible(tester, find.text('Delete activity'));
      expect(_row('id-1'), findsNothing);
    });

    testPage('hiding every activity leaves a check-in that can be saved', (
      WidgetTester tester,
    ) async {
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(tester, find.text('Manage activities'));
      while (find.text('Hide').evaluate().isNotEmpty) {
        await tapVisible(tester, find.text('Hide').first);
      }
      await _closeManager(tester);
      expect(find.text('No activities selected'), findsOneWidget);
      await tapVisible(
        tester,
        find.byKey(const Key('moodMedicineSaveCheckIn')),
      );
      expect(viewModel.readyState!.snapshot.entries, hasLength(1));
    });

    testPage('shows the message and retry, and stays open after it', (
      WidgetTester tester,
    ) async {
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(tester, find.text('Manage activities'));
      memory.onPersist = (_, _, _) => throw StateError('offline');
      await _addActivity(tester, 'Nature', icon: '🌳');
      expect(viewModel.readyState!.snapshot.customActivities, isEmpty);
      expect(find.text('Try again'), findsOneWidget);

      memory.onPersist = null;
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.text('Try again'), findsNothing);
      expect(find.byType(ActivityManager), findsOneWidget);
      expect(viewModel.readyState!.snapshot.customActivities, hasLength(1));
    });

    testPage('the graph and legend use the marker color until deleted', (
      WidgetTester tester,
    ) async {
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(tester, find.text('Manage activities'));
      await _addActivity(
        tester,
        'Nature',
        color: MoodMedicineActivityColor.green,
      );
      await _closeManager(tester);
      await tapVisible(
        tester,
        find.byKey(const Key('moodMedicineActivityid-1')),
      );
      await tapVisible(
        tester,
        find.byKey(const Key('moodMedicineSaveCheckIn')),
      );

      Map<String, Color> graph() => tester
          .widget<MoodMedicineTrendChart>(find.byType(MoodMedicineTrendChart))
          .activityColors;
      ChoiceChip legend() => tester.widget<ChoiceChip>(
        find.byKey(const Key('moodMedicineOverlayid-1')),
      );
      final Color green = AppColorTokens.light.planSupport;
      expect(graph()['id-1'], green);
      expect(legend().backgroundColor, green.withValues(alpha: 0.12));

      await viewModel.setCustomActivityHidden('id-1', hidden: true);
      await tester.pumpAndSettle();
      expect(graph()['id-1'], green);
      final List<List<String>> reported = <List<String>>[];
      viewModel.addListener(() {
        if (viewModel.readyState?.export.input case final input?) {
          reported.add(input.days.single.activities);
        }
      });
      await viewModel.buildReport();
      expect(reported.first, <String>['Nature']);

      await viewModel.deleteCustomActivity('id-1');
      await tester.pumpAndSettle();
      expect(graph(), isNot(contains('id-1')));
      expect((legend().label as Text).data, 'Nature');
      expect(
        legend().backgroundColor,
        buildLightTheme().colorScheme.tertiary.withValues(alpha: 0.12),
      );
    });
  });

  group('Manage emotions', () {
    testPage('adds and hides built-in emotions', (
      WidgetTester tester,
    ) async {
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(
        tester,
        find.byKey(const Key('moodMedicineEmotionlonely')),
      );
      await tapVisible(tester, find.text('Manage emotions'));
      expect(find.text('Add'), findsNWidgets(24));
      expect(find.text('Hide'), findsNWidgets(10));

      await tapVisible(tester, _action(tester, 'curious'));
      expect(_chip(tester, 'moodMedicineEmotioncurious').selected, isFalse);
      await tapVisible(tester, _action(tester, 'lonely'));
      expect(find.byKey(const Key('moodMedicineEmotionlonely')), findsNothing);
      expect(viewModel.readyState!.checkInForm.emotionIds, isEmpty);
    });

    testPage('hiding every emotion shows the empty text and still saves', (
      WidgetTester tester,
    ) async {
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(tester, find.text('Manage emotions'));
      while (find.text('Hide').evaluate().isNotEmpty) {
        await tapVisible(tester, find.text('Hide').first);
      }
      await _closeManager(tester);
      expect(
        find.text(
          'No emotions in your list. '
          'You can add some in "Manage emotions".',
        ),
        findsOneWidget,
      );
      await tapVisible(
        tester,
        find.byKey(const Key('moodMedicineSaveCheckIn')),
      );
      expect(viewModel.readyState!.snapshot.entries, hasLength(1));
    });

    testPage('adds, renames, hides and deletes a personal emotion', (
      WidgetTester tester,
    ) async {
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(tester, find.text('Manage emotions'));
      await _addEmotion(tester, ' Homesick ');
      expect(_chip(tester, 'moodMedicineEmotionid-1').selected, isFalse);

      await tapVisible(tester, find.byTooltip('Edit Homesick'));
      await tapVisible(tester, find.text('Save'));
      expect(find.byKey(_emotionField), findsNothing);
      await tapVisible(tester, find.byTooltip('Edit Homesick'));
      await tester.enterText(find.byKey(_emotionField), 'Missing home');
      await tapVisible(tester, find.text('Save'));

      await tapVisible(tester, _action(tester, 'id-1'));
      expect(find.byTooltip('Edit Missing home'), findsNothing);
      await tapVisible(tester, _action(tester, 'id-1'));

      await tapVisible(tester, find.byTooltip('Delete Missing home'));
      expect(find.text('Delete this emotion?'), findsOneWidget);
      await tapVisible(tester, find.text('Cancel'));
      expect(_row('id-1'), findsOneWidget);
      await tapVisible(tester, find.byTooltip('Delete Missing home'));
      await tapVisible(tester, find.text('Delete emotion'));
      expect(_row('id-1'), findsNothing);
      expect(find.byKey(const Key('moodMedicineEmotionid-1')), findsNothing);
    });

    testPage('explains blank and duplicate names and limits the length', (
      WidgetTester tester,
    ) async {
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(tester, find.text('Manage emotions'));
      await _addEmotion(tester, '   ');
      expect(find.text('Enter an emotion name.'), findsOneWidget);
      await tester.enterText(find.byKey(_emotionField), 'CURIOUS');
      await tapVisible(tester, find.text('Save'));
      expect(
        find.textContaining('This emotion already exists.'),
        findsOneWidget,
      );
      expect(viewModel.readyState!.snapshot.customEmotions, isEmpty);

      // One family emoji is many code units but one visible character.
      final String longest = '👨‍👩‍👧${'a' * 19}';
      await tester.enterText(find.byKey(_emotionField), longest);
      await tester.enterText(find.byKey(_emotionField), '${longest}b');
      await tapVisible(tester, find.text('Save'));
      expect(
        viewModel.readyState!.snapshot.customEmotions.single.label,
        longest,
      );
    });

    testPage('keeps the list and offers retry when a change fails', (
      WidgetTester tester,
    ) async {
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(tester, find.text('Manage emotions'));
      memory.onPersist = (_, _, _) => throw StateError('offline');
      await tapVisible(tester, _action(tester, 'lonely'));
      expect(
        viewModel.readyState!.snapshot.listedEmotionIds,
        contains('lonely'),
      );
      expect(find.text('Try again'), findsOneWidget);
      memory.onPersist = null;
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.byType(EmotionManager), findsOneWidget);
      expect(find.byKey(const Key('moodMedicineEmotionlonely')), findsNothing);
    });

    testPage('adds a personal emotion on retry after a failed save', (
      WidgetTester tester,
    ) async {
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(tester, find.text('Manage emotions'));
      memory.onPersist = (_, _, _) => throw StateError('offline');
      await _addEmotion(tester, 'Homesick');
      expect(viewModel.readyState!.snapshot.customEmotions, isEmpty);

      memory.onPersist = null;
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(
        viewModel.readyState!.snapshot.customEmotions.single.label,
        'Homesick',
      );
      expect(find.byKey(const Key('moodMedicineEmotionid-1')), findsOneWidget);
    });

    testPage('follows the app language except for personal names', (
      WidgetTester tester,
    ) async {
      await viewModel.load(initialView: MoodMedicineInitialView.checkIn);
      await viewModel.addCustomEmotion('Homesick');
      await viewModel.setEmotionListed('curious', listed: true);
      await openCheckIn(tester: tester, viewModel: viewModel);
      expect(find.text('Curious'), findsOneWidget);
      // Switches while the check-in is open.
      await tester.pumpWidget(
        moodPage(viewModel: viewModel, locale: const Locale('he')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Curious'), findsNothing);
      expect(find.text('סקרן.ית'), findsOneWidget);
      expect(find.text('Homesick'), findsOneWidget);
    });
  });

  group('accessibility', () {
    testPage('names the item in each action and the state of each choice', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      await openCheckIn(tester: tester, viewModel: viewModel);
      await tapVisible(tester, find.text('Manage emotions'));
      expect(
        tester.getSemantics(find.bySemanticsLabel('Hide Lonely')),
        isSemantics(isButton: true, isEnabled: true, hasTapAction: true),
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('In your list')),
        isSemantics(label: 'In your list', isHeader: true),
      );
      expect(
        tester.getSemantics(_nameNode('lonely')),
        isSemantics(label: 'Lonely', isHeader: false),
      );
      await _closeManager(tester);
      await tapVisible(tester, find.text('Manage activities'));
      expect(
        tester.getSemantics(_nameNode('music')),
        isSemantics(label: 'Music', isHeader: false),
      );
      await tapVisible(tester, find.text('Add personal activity'));
      final SemanticsNode field = tester.getSemantics(
        find.byKey(_activityField),
      );
      expect(field, isSemantics(isTextField: true));
      // The hint follows the name.
      expect(field.label, startsWith('Activity name'));
      await tapVisible(tester, find.byKey(const Key('moodMedicineIcon🌳')));
      await tapVisible(tester, find.byKey(const Key('moodMedicineColorgreen')));
      for (final (String label, bool selected) in <(String, bool)>[
        ('🌳', true),
        ('🌸', false),
        ('Heart (default)', false),
        ('Green', true),
        ('Grey', false),
      ]) {
        expect(
          tester.getSemantics(find.bySemanticsLabel(label)),
          isSemantics(isSelected: selected, hasTapAction: true),
          reason: label,
        );
      }
      handle.dispose();
    });

    for (final Locale locale in AppLocalizations.supportedLocales) {
      testPage('fits a small phone at 3x text in $locale', (
        WidgetTester tester,
      ) async {
        await viewModel.load(initialView: MoodMedicineInitialView.checkIn);
        await viewModel.addCustomActivity(
          'Nature',
          icon: '🌳',
          color: MoodMedicineActivityColor.green,
        );
        await viewModel.addCustomEmotion('A twenty letter name');
        await openCheckIn(
          tester: tester,
          viewModel: viewModel,
          locale: locale,
          dark: true,
          textScale: 3,
          size: const Size(360, 740),
        );
        // The insights heading behind the sheet already overflowed at this size.
        // Two or more errors would read "Multiple exceptions".
        expect(
          tester.takeException().toString(),
          startsWith('A RenderFlex overflowed'),
        );
        final AppLocalizations l10n = AppLocalizations.of(
          tester.element(find.byType(Scaffold).first),
        )!;
        await tapVisible(tester, find.text(l10n.moodMedicineManageEmotions));
        final Finder list = find.descendant(
          of: find.byType(EmotionManager),
          matching: find.byType(Scrollable),
        );
        await tester.scrollUntilVisible(
          find.text(l10n.moodMedicineAddCustomEmotion),
          300,
          scrollable: list.first,
          maxScrolls: 100,
        );
        await _closeManager(tester);

        await tapVisible(tester, find.text(l10n.moodMedicineManageActivities));
        final Finder edit = find.byTooltip('${l10n.moodMedicineEdit} Nature');
        await tester.scrollUntilVisible(
          edit,
          300,
          scrollable: find
              .descendant(
                of: find.byType(ActivityManager),
                matching: find.byType(Scrollable),
              )
              .first,
          maxScrolls: 100,
        );
        await tapVisible(tester, edit);
        await tapVisible(tester, find.byKey(const Key('moodMedicineIcon☕')));
        await tapVisible(tester, find.byKey(const Key('moodMedicineColorred')));
        expect(
          Directionality.of(tester.element(find.byKey(_activityField))),
          locale.languageCode == 'en' ? TextDirection.ltr : TextDirection.rtl,
        );
        await tapVisible(tester, find.text(l10n.moodMedicineSaveActivity));
        expect(
          viewModel.readyState!.snapshot.customActivities.single.color,
          MoodMedicineActivityColor.red,
        );
        expect(tester.takeException(), isNull);
      });
    }

    for (final bool dark in <bool>[false, true]) {
      testPage('activity names are readable, dark: $dark', (
        WidgetTester tester,
      ) async {
        await viewModel.load(initialView: MoodMedicineInitialView.checkIn);
        for (final MoodMedicineActivityColor color
            in MoodMedicineActivityColor.values.skip(1)) {
          await viewModel.addCustomActivity(color.name, color: color);
        }
        await openCheckIn(tester: tester, viewModel: viewModel, dark: dark);
        await tapVisible(tester, find.text('Manage activities'));
        for (final MoodMedicineActivityColor color
            in MoodMedicineActivityColor.values.skip(1)) {
          final Color background = color.background(
            tester.element(find.byType(ActivityManager)),
          )!;
          // One in the check-in chip and one in the manager row.
          final Finder names = find.text(color.name);
          expect(names, findsNWidgets(2));
          for (final RenderParagraph name
              in tester.renderObjectList<RenderParagraph>(
                find.descendant(of: names, matching: find.byType(RichText)),
              )) {
            expect(
              _contrast(name.text.style!.color!, background),
              greaterThanOrEqualTo(4.5),
              reason: color.name,
            );
          }
        }
      });
    }
  });
}
