import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utils/app_link_helper.dart';
import '../../utils/external_browser_launcher.dart';
import '../routing/app_router.dart';
import '../routing/app_routes.dart';

/// One piece of a message: plain text, or a web link that can be tapped.
@immutable
class MessageTextSegment {
  const MessageTextSegment.text(this.text) : isLink = false;
  const MessageTextSegment.link(this.text) : isLink = true;

  final String text;
  final bool isLink;

  @override
  bool operator ==(Object other) =>
      other is MessageTextSegment &&
      other.text == text &&
      other.isLink == isLink;

  @override
  int get hashCode => Object.hash(text, isLink);

  @override
  String toString() => isLink ? 'link($text)' : 'text($text)';
}

final RegExp _linkPattern = RegExp(r'https?://[^\s<>"]+', caseSensitive: false);
const String _trailingPunctuation = '.,!?;:)]}\'"';

const Map<String, String> _bracketPairs = {')': '(', ']': '[', '}': '{'};

/// True when [link] ends in a closing bracket that matches an opening one in
/// the link itself, as in a Wikipedia link ending in "_(mathematics)".
bool _closesBracketInLink(String link) {
  final close = link[link.length - 1];
  final open = _bracketPairs[close];
  if (open == null) return false;
  var opens = 0;
  var closes = 0;
  for (final char in link.split('')) {
    if (char == open) opens++;
    if (char == close) closes++;
  }
  return opens >= closes;
}

/// Splits [text] into plain text and http(s) links. Punctuation that ends a
/// sentence right after a link stays as text, so "see https://x.com." links
/// only "https://x.com".
List<MessageTextSegment> splitMessageLinks(String text) {
  final segments = <MessageTextSegment>[];
  var cursor = 0;
  for (final match in _linkPattern.allMatches(text)) {
    var link = match.group(0)!;
    while (link.isNotEmpty &&
        _trailingPunctuation.contains(link[link.length - 1]) &&
        !_closesBracketInLink(link)) {
      link = link.substring(0, link.length - 1);
    }
    final scheme = link.indexOf('://');
    if (scheme < 0 || link.length <= scheme + 3) continue;

    if (match.start > cursor) {
      segments.add(
        MessageTextSegment.text(text.substring(cursor, match.start)),
      );
    }
    segments.add(MessageTextSegment.link(link));
    cursor = match.start + link.length;
  }
  if (cursor < text.length) {
    segments.add(MessageTextSegment.text(text.substring(cursor)));
  }
  return segments;
}

/// Message text where web links can be tapped. Wreadom links open the matching
/// screen in the app; other links open in the app that handles them (for an
/// Instagram reel, the Instagram app when it is installed).
class LinkifiedMessageText extends StatefulWidget {
  const LinkifiedMessageText(this.text, {super.key, this.style});

  final String text;
  final TextStyle? style;

  @override
  State<LinkifiedMessageText> createState() => _LinkifiedMessageTextState();
}

class _LinkifiedMessageTextState extends State<LinkifiedMessageText> {
  final List<TapGestureRecognizer> _recognizers = [];

  @override
  void dispose() {
    _disposeRecognizers();
    super.dispose();
  }

  void _disposeRecognizers() {
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    _recognizers.clear();
  }

  Future<void> _openLink(String link) async {
    final uri = Uri.tryParse(link);
    if (uri == null) return;

    // Same order as the app's deep-link handler: WhatsApp pairing links open
    // the in-app linking screen, then `?open=web` links go to the browser.
    final whatsAppToken = AppLinkHelper.whatsAppLinkToken(uri);
    if (whatsAppToken != null) {
      await Navigator.of(context).pushNamed(
        AppRoutes.whatsAppLink,
        arguments: WhatsAppLinkArguments(token: whatsAppToken),
      );
      return;
    }
    if (AppLinkHelper.wantsExternalWeb(uri)) {
      await ExternalBrowserLauncher.open(uri);
      return;
    }

    final settings = AppRouter.routeSettingsForAppLink(link);
    if (settings?.name != null) {
      await Navigator.of(
        context,
      ).pushNamed(settings!.name!, arguments: settings.arguments);
      return;
    }

    final isWreadom =
        uri.host == AppLinkHelper.host || uri.host == AppLinkHelper.wwwHost;
    if (isWreadom) {
      // wreadom.in is an app link, so a plain launch would come straight back
      // into this app.
      await ExternalBrowserLauncher.open(uri);
      return;
    }
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final segments = splitMessageLinks(widget.text);
    if (!segments.any((segment) => segment.isLink)) {
      return Text(widget.text, style: widget.style);
    }

    _disposeRecognizers();
    final theme = Theme.of(context);
    final baseStyle = widget.style ?? DefaultTextStyle.of(context).style;
    final linkStyle = baseStyle.copyWith(
      color: theme.colorScheme.primary,
      decoration: TextDecoration.underline,
      decorationColor: theme.colorScheme.primary,
    );

    final spans = <InlineSpan>[];
    for (final segment in segments) {
      if (!segment.isLink) {
        spans.add(TextSpan(text: segment.text));
        continue;
      }
      final link = segment.text;
      final recognizer = TapGestureRecognizer()..onTap = () => _openLink(link);
      _recognizers.add(recognizer);
      spans.add(TextSpan(text: link, style: linkStyle, recognizer: recognizer));
    }

    return Text.rich(TextSpan(style: baseStyle, children: spans));
  }
}
