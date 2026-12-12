import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final script = File('web/device_redirect.js').readAsStringSync();

  test('index.html loads the device redirect before Flutter starts', () {
    final index = File('web/index.html').readAsStringSync();
    final redirect = index.indexOf('<script src="device_redirect.js">');
    final bootstrap = index.indexOf('flutter_bootstrap.js');
    expect(redirect, greaterThanOrEqualTo(0));
    expect(redirect, lessThan(bootstrap));
  });

  test('stay-on-web choice is session-only and legacy flag is cleared', () {
    expect(script, contains("localStorage.removeItem(stayOnWebKey)"));
    expect(script, isNot(contains('localStorage.setItem')));
    expect(script, contains("sessionStorage.setItem(stayOnWebKey, '1')"));
    expect(script, contains("stayParam === '0'"));
  });

  test('Android opens the app with a Play Store fallback', () {
    expect(script, contains('intent://wreadom.in'));
    expect(script, contains('package=in.wreadom.app'));
    expect(script, contains('S.browser_fallback_url='));
    expect(
      script,
      contains('https://play.google.com/store/apps/details?id=in.wreadom.app'),
    );
  });

  test('desktop still goes to wreadom.in', () {
    expect(script, contains("'https://wreadom.in' + window.location.pathname"));
  });
}
