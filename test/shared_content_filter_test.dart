import 'package:flutter_test/flutter_test.dart';
import 'package:librebook_flutter/src/utils/shared_content_filter.dart';

void main() {
  test('wreadom.in link opens are not treated as shares', () {
    expect(
      isAppDeepLinkShare('https://wreadom.in/whatsapp/link?t=abc&open=web'),
      isTrue,
    );
    expect(isAppDeepLinkShare('https://www.wreadom.in/book/123'), isTrue);
    expect(isAppDeepLinkShare('http://WREADOM.in/'), isTrue);
  });

  test('real shared text and other links still go to the writer pad', () {
    expect(isAppDeepLinkShare('एक छोटी सी कविता'), isFalse);
    expect(isAppDeepLinkShare('Read this https://wreadom.in/book/1'), isFalse);
    expect(isAppDeepLinkShare('https://example.com/story'), isFalse);
    expect(isAppDeepLinkShare('/data/user/0/app/cache/photo.jpg'), isFalse);
    expect(isAppDeepLinkShare(null), isFalse);
  });
}
