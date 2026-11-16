import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:librebook_flutter/src/localization/generated/app_localizations.dart';
import 'package:librebook_flutter/src/presentation/screens/whatsapp_link_screen.dart';
import 'package:librebook_flutter/src/utils/app_link_helper.dart';

class _FakeFunctions {
  _FakeFunctions(this.info);

  Map<String, dynamic> info;
  final calls = <String, Map<String, dynamic>>{};
  Map<String, dynamic> Function()? afterUnlink;

  Future<Map<String, dynamic>> call(String name, Map<String, dynamic> data) async {
    calls[name] = data;
    switch (name) {
      case 'getWhatsAppLinkInfo':
        return info;
      case 'confirmWhatsAppLink':
        return {'linked': true, 'last4': info['last4']};
      case 'unlinkWhatsApp':
        if (afterUnlink != null) info = afterUnlink!();
        return {'unlinked': 1};
    }
    throw StateError('unexpected $name');
  }
}

Widget _app(Widget child, {Locale locale = const Locale('en')}) => MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    );

const _ok = {
  'valid': true,
  'last4': '3363',
  'allowed': true,
  'numberLinkedElsewhere': false,
  'accountLinkedLast4': null,
};

void main() {
  group('AppLinkHelper.whatsAppLinkToken', () {
    test('reads the token from the bot link, open=web or not', () {
      expect(
        AppLinkHelper.whatsAppLinkToken(
          Uri.parse('https://wreadom.in/whatsapp-link?t=abc123&open=web'),
        ),
        'abc123',
      );
      expect(
        AppLinkHelper.whatsAppLinkToken(
          Uri.parse('https://www.wreadom.in/whatsapp-link/?t=x'),
        ),
        'x',
      );
    });

    test('ignores other links and links without a token', () {
      for (final link in [
        'https://wreadom.in/whatsapp-link?open=web',
        'https://wreadom.in/privacy?open=web',
        'https://example.com/whatsapp-link?t=abc',
        'https://wreadom.in/book/whatsapp-link?t=abc',
      ]) {
        expect(AppLinkHelper.whatsAppLinkToken(Uri.parse(link)), isNull, reason: link);
      }
      // Other open=web links still go to the browser.
      expect(
        AppLinkHelper.wantsExternalWeb(Uri.parse('https://wreadom.in/privacy?open=web')),
        isTrue,
      );
    });
  });

  testWidgets('links after consent, then offers Return to WhatsApp', (tester) async {
    final fake = _FakeFunctions(Map.of(_ok));
    final opened = <Uri>[];
    await tester.pumpWidget(_app(WhatsAppLinkView(
      token: 'TOKEN',
      accountName: 'Test User',
      call: fake.call,
      botNumber: '918209975752',
      openUrl: (uri) async => opened.add(uri),
    )));
    await tester.pumpAndSettle();

    expect(fake.calls['getWhatsAppLinkInfo'], {'token': 'TOKEN'});
    expect(find.text('•••• ••3363'), findsOneWidget);
    expect(find.text('Link WhatsApp to Test User'), findsOneWidget);

    final confirm = find.byKey(const Key('whatsapp-link-confirm'));
    await tester.ensureVisible(confirm);
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);

    await tester.tap(find.byKey(const Key('whatsapp-link-consent')));
    await tester.pump();
    await tester.tap(confirm);
    await tester.pumpAndSettle();

    expect(fake.calls['confirmWhatsAppLink'], {'token': 'TOKEN', 'consent': true});
    expect(find.text('Account linked'), findsOneWidget);
    // Only a button: WhatsApp is not opened by itself.
    expect(opened, isEmpty);
    await tester.tap(find.byKey(const Key('whatsapp-link-return')));
    expect(opened.single.toString(), 'https://wa.me/918209975752');
  });

  testWidgets('expired link shows the reason and how to get a new one', (tester) async {
    final fake = _FakeFunctions({'valid': false, 'reason': 'This link has expired.'});
    await tester.pumpWidget(_app(WhatsAppLinkView(token: 'T', call: fake.call)));
    await tester.pumpAndSettle();

    expect(find.text('Link not valid'), findsOneWidget);
    expect(find.textContaining('This link has expired.'), findsOneWidget);
    expect(find.byKey(const Key('whatsapp-link-confirm')), findsNothing);
  });

  testWidgets('number linked to another account cannot be linked (Hindi)', (tester) async {
    final fake = _FakeFunctions({..._ok, 'numberLinkedElsewhere': true});
    await tester.pumpWidget(_app(
      WhatsAppLinkView(token: 'T', call: fake.call),
      locale: const Locale('hi'),
    ));
    await tester.pumpAndSettle();

    expect(find.text('यह नंबर दूसरे खाते से जुड़ा है'), findsOneWidget);
    expect(find.byKey(const Key('whatsapp-link-confirm')), findsNothing);
  });

  testWidgets('account with another number: unlink old, then link the new one', (tester) async {
    final fake = _FakeFunctions({..._ok, 'accountLinkedLast4': '0029'})
      ..afterUnlink = () => Map.of(_ok);
    await tester.pumpWidget(_app(WhatsAppLinkView(token: 'T', call: fake.call)));
    await tester.pumpAndSettle();

    expect(find.text('A number is already linked'), findsOneWidget);
    await tester.tap(find.byKey(const Key('whatsapp-link-unlink-old')));
    await tester.pumpAndSettle();

    expect(fake.calls.containsKey('unlinkWhatsApp'), isTrue);
    expect(find.byKey(const Key('whatsapp-link-confirm')), findsOneWidget);
  });

  testWidgets('account with another number: keep old', (tester) async {
    final fake = _FakeFunctions({..._ok, 'accountLinkedLast4': '0029'});
    await tester.pumpWidget(_app(WhatsAppLinkView(token: 'T', call: fake.call)));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('whatsapp-link-keep-old')));
    await tester.pumpAndSettle();

    expect(find.text('Old number stays linked'), findsOneWidget);
    expect(fake.calls.containsKey('unlinkWhatsApp'), isFalse);
  });

  testWidgets('not allowed (pilot) shows coming soon', (tester) async {
    final fake = _FakeFunctions({..._ok, 'allowed': false});
    await tester.pumpWidget(_app(WhatsAppLinkView(token: 'T', call: fake.call)));
    await tester.pumpAndSettle();

    expect(find.text('Coming soon'), findsOneWidget);
  });
}
