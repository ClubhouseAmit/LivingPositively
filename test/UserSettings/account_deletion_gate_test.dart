@TestOn('vm')
library;

import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/auth/data/account_deletion_repository.dart';
import 'package:mazilon/features/user_settings/ui/account_deletion_gate.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/widget_test_scaffold.dart';

void main() {
  const content = Key('appContent');
  late int ready;
  late SharedPreferences prefs;

  setUp(() async {
    registerTestServices();
    SharedPreferences.setMockInitialValues({'userId': 'alice'});
    prefs = await SharedPreferences.getInstance();
    ready = 0;
  });

  tearDown(resetTestServices);

  Future<void> launch(WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => UserInformation(),
        child: AccountDeletionGate.forTesting(
          createRepository: (_) => const AccountDeletionRepository(),
          onReady: () => ready++,
          child: const SizedBox(key: content),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('normal launch starts without a status request', (tester) async {
    await launch(tester);
    expect(find.byKey(content), findsOneWidget);
    expect(ready, 1);
  });

  testWidgets('unresolved request offers retry and support on restart', (
    tester,
  ) async {
    await prefs.setString(
      'accountDeletion.inFlight',
      jsonEncode({'uid': 'alice', 'accepted': false}),
    );
    await launch(tester);
    expect(find.byKey(content), findsNothing);
    expect(ready, 0);
    expect(find.text('Retry deletion'), findsOneWidget);
    expect(find.text('Contact support'), findsOneWidget);
    await tester.tap(find.text('Retry deletion'));
    await tester.pumpAndSettle();
    expect(prefs.containsKey('accountDeletion.inFlight'), isTrue);
    expect(find.text('Contact support'), findsOneWidget);
    expect(ready, 0);
  });
}
