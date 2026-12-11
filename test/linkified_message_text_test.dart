import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:librebook_flutter/src/presentation/widgets/linkified_message_text.dart';

void main() {
  group('splitMessageLinks', () {
    test('returns plain text when there is no link', () {
      expect(splitMessageLinks('Hello reader'), const [
        MessageTextSegment.text('Hello reader'),
      ]);
    });

    test('finds a link on its own line after the message', () {
      expect(
        splitMessageLinks(
          'Your reel is live!\n\nhttps://www.instagram.com/reel/abc123/',
        ),
        const [
          MessageTextSegment.text('Your reel is live!\n\n'),
          MessageTextSegment.link('https://www.instagram.com/reel/abc123/'),
        ],
      );
    });

    test('keeps sentence punctuation out of the link', () {
      expect(
        splitMessageLinks('Follow us at https://instagram.com/wreadom.in.'),
        const [
          MessageTextSegment.text('Follow us at '),
          MessageTextSegment.link('https://instagram.com/wreadom.in'),
          MessageTextSegment.text('.'),
        ],
      );
    });

    test('finds more than one link', () {
      final segments = splitMessageLinks(
        'a https://wreadom.in/book/1 b http://example.com/x c',
      );
      expect(segments.where((s) => s.isLink).map((s) => s.text), [
        'https://wreadom.in/book/1',
        'http://example.com/x',
      ]);
      expect(
        segments.map((s) => s.text).join(),
        'a https://wreadom.in/book/1 b http://example.com/x c',
      );
    });

    test('keeps a closing bracket that belongs to the link', () {
      expect(
        splitMessageLinks(
          'Read https://en.wikipedia.org/wiki/Set_(mathematics) today',
        ),
        const [
          MessageTextSegment.text('Read '),
          MessageTextSegment.link(
            'https://en.wikipedia.org/wiki/Set_(mathematics)',
          ),
          MessageTextSegment.text(' today'),
        ],
      );
    });

    test('drops a closing bracket that wraps the link', () {
      expect(splitMessageLinks('(see https://wreadom.in/help)'), const [
        MessageTextSegment.text('(see '),
        MessageTextSegment.link('https://wreadom.in/help'),
        MessageTextSegment.text(')'),
      ]);
    });

    test('ignores a bare scheme', () {
      expect(splitMessageLinks('see https:// later'), const [
        MessageTextSegment.text('see https:// later'),
      ]);
    });
  });

  testWidgets('shows a tappable link inside message text', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LinkifiedMessageText('Watch https://instagram.com/reel/x/'),
        ),
      ),
    );

    final richText = tester.widget<RichText>(
      find.byWidgetPredicate(
        (widget) =>
            widget is RichText &&
            widget.text.toPlainText() == 'Watch https://instagram.com/reel/x/',
      ),
    );
    final linkSpans = <TextSpan>[];
    richText.text.visitChildren((span) {
      if (span is TextSpan && span.recognizer is TapGestureRecognizer) {
        linkSpans.add(span);
      }
      return true;
    });
    expect(linkSpans.map((span) => span.text), [
      'https://instagram.com/reel/x/',
    ]);
  });
}
