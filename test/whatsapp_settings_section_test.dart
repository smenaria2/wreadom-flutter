import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:librebook_flutter/src/localization/generated/app_localizations.dart';
import 'package:librebook_flutter/src/presentation/components/whatsapp/whatsapp_settings_section.dart';

Widget _app(Widget child, {Locale locale = const Locale('en')}) => MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: SingleChildScrollView(child: child)),
    );

void main() {
  testWidgets('shows the linked number and a remove button', (tester) async {
    final db = FakeFirebaseFirestore();
    await db.doc('users/u1/private/account').set({
      'whatsapp': {
        'phone': '+919876543210',
        'last4': '3210',
        'linkedAt': DateTime(2026, 11, 15).millisecondsSinceEpoch,
      },
    });

    await tester.pumpWidget(_app(WhatsAppSettingsSection(userId: 'u1', firestore: db)));
    await tester.pumpAndSettle();

    expect(find.text('Publish from WhatsApp'), findsOneWidget);
    expect(find.text('+919876543210'), findsOneWidget);
    expect(find.byKey(const Key('whatsapp-remove')), findsOneWidget);
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(find.text('Terms of Use'), findsOneWidget);
  });

  testWidgets('not linked: explains how to connect (Hindi)', (tester) async {
    final db = FakeFirebaseFirestore();

    await tester.pumpWidget(_app(
      WhatsAppSettingsSection(userId: 'u2', firestore: db),
      locale: const Locale('hi'),
    ));
    await tester.pumpAndSettle();

    expect(find.text('कोई नंबर नहीं जुड़ा'), findsOneWidget);
    expect(find.byKey(const Key('whatsapp-remove')), findsNothing);
    // No WHATSAPP_BOT_NUMBER define in tests: the connect button is hidden.
    expect(find.byKey(const Key('whatsapp-connect')), findsNothing);
    expect(find.text('WhatsApp से प्रकाशन जल्द आ रहा है।'), findsOneWidget);
  });

  testWidgets('falls back to the masked number when only last4 is stored', (tester) async {
    final db = FakeFirebaseFirestore();
    await db.doc('users/u3/private/account').set({'whatsapp': {'last4': '0029'}});

    await tester.pumpWidget(_app(WhatsAppSettingsSection(userId: 'u3', firestore: db)));
    await tester.pumpAndSettle();

    expect(find.text('•••• ••0029'), findsOneWidget);
  });
}
