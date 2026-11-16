import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../config/env_config.dart';
import '../../localization/generated/app_localizations.dart';
import '../providers/auth_providers.dart';
import '../routing/app_routes.dart';
import '../widgets/glass_scaffold.dart';
import '../widgets/glass_surface.dart';
import '../widgets/whatsapp_brand_icon.dart';
import 'login_screen.dart';

/// Calls a Cloud Function and returns its data (injectable for tests).
typedef WhatsAppLinkCaller =
    Future<Map<String, dynamic>> Function(String name, Map<String, dynamic> data);

Future<Map<String, dynamic>> _callFunction(
  String name,
  Map<String, dynamic> data,
) async {
  final result = await FirebaseFunctions.instance.httpsCallable(name).call(data);
  final raw = result.data;
  return raw is Map ? Map<String, dynamic>.from(raw) : <String, dynamic>{};
}

/// Opened from the bot's link `https://wreadom.in/whatsapp-link?t=…`: links
/// the WhatsApp number to the signed-in account without leaving the app.
/// Mirrors the web `pages/WhatsAppLinkPage.tsx` (same callables and cases).
/// Signed out → the login screen, then this continues with the same token.
class WhatsAppLinkScreen extends ConsumerWidget {
  const WhatsAppLinkScreen({super.key, required this.token});

  final String token;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authStateProvider);
    return auth.when(
      data: (user) {
        if (user == null) return const LoginScreen();
        final profile = ref.watch(currentUserProvider).asData?.value;
        final name = [profile?.penName, profile?.displayName, profile?.username]
            .firstWhere(
              (v) => v != null && v.trim().isNotEmpty,
              orElse: () => null,
            );
        return WhatsAppLinkView(
          key: ValueKey(user.uid),
          token: token,
          accountName: name?.trim(),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) => const LoginScreen(),
    );
  }
}

enum _Phase { checking, ready, done, keptOld }

class WhatsAppLinkView extends StatefulWidget {
  const WhatsAppLinkView({
    super.key,
    required this.token,
    this.accountName,
    this.call,
    this.botNumber,
    this.openUrl,
  });

  final String token;
  final String? accountName;
  final WhatsAppLinkCaller? call;
  final String? botNumber;
  final Future<void> Function(Uri uri)? openUrl;

  @override
  State<WhatsAppLinkView> createState() => _WhatsAppLinkViewState();
}

class _WhatsAppLinkViewState extends State<WhatsAppLinkView> {
  _Phase _phase = _Phase.checking;
  Map<String, dynamic> _info = const {};
  String? _error;
  bool _consent = false;
  bool _busy = false;

  WhatsAppLinkCaller get _call => widget.call ?? _callFunction;

  String get _last4 => '${_info['last4'] ?? ''}';

  @override
  void initState() {
    super.initState();
    _check();
  }

  String? _messageOf(Object error) {
    if (error is FirebaseFunctionsException) {
      final message = error.message?.trim();
      if (message != null && message.isNotEmpty) return message;
    }
    return null;
  }

  Future<void> _check() async {
    setState(() {
      _phase = _Phase.checking;
      _error = null;
    });
    try {
      final info = await _call('getWhatsAppLinkInfo', {'token': widget.token});
      if (!mounted) return;
      setState(() {
        _info = info;
        _phase = _Phase.ready;
      });
    } catch (error) {
      debugPrint('WhatsApp link check failed: $error');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      setState(() {
        _info = const {};
        _error = _messageOf(error) ?? l10n.whatsappLinkCheckFailed;
        _phase = _Phase.ready;
      });
    }
  }

  Future<void> _confirm() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await _call('confirmWhatsAppLink', {
        'token': widget.token,
        'consent': true,
      });
      if (mounted) setState(() => _phase = _Phase.done);
    } catch (error) {
      debugPrint('WhatsApp link confirm failed: $error');
      if (mounted) {
        setState(() => _error = _messageOf(error) ?? l10n.whatsappLinkFailed);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _unlinkOld() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await _call('unlinkWhatsApp', const {});
      if (mounted) await _check();
    } catch (error) {
      debugPrint('WhatsApp unlink (old number) failed: $error');
      if (mounted) {
        setState(() => _error = _messageOf(error) ?? l10n.whatsappRemoveFailed);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _open(Uri uri) async {
    final open = widget.openUrl;
    if (open != null) return open(uri);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _close() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      navigator.pushReplacementNamed(AppRoutes.main);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return GlassScaffold(
      appBar: glassAppBar(title: Text(l10n.whatsappLinkScreenTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          GlassSurface(
            strong: true,
            padding: const EdgeInsets.all(20),
            child: _phase == _Phase.checking
                ? const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  )
                : _content(context, l10n),
          ),
        ],
      ),
    );
  }

  Widget _content(BuildContext context, AppLocalizations l10n) {
    final info = _info;
    if (_phase == _Phase.done) return _doneCard(context, l10n);
    if (info.isEmpty) {
      return _message(
        context,
        title: l10n.whatsappLinkProblemTitle,
        body: _error ?? l10n.whatsappLinkCheckFailed,
        isError: true,
        actions: [
          FilledButton(onPressed: _check, child: Text(l10n.retry)),
        ],
      );
    }
    if (info['valid'] != true) {
      final reason = '${info['reason'] ?? ''}'.trim();
      return _message(
        context,
        title: l10n.whatsappLinkInvalidTitle,
        body: [
          if (reason.isNotEmpty) reason,
          l10n.whatsappLinkInvalidHint,
        ].join('\n\n'),
        actions: [_closeButton(l10n)],
      );
    }
    if (info['allowed'] != true) {
      return _message(
        context,
        title: l10n.whatsappLinkNotAllowedTitle,
        body: l10n.whatsappLinkNotAllowed,
        actions: [_closeButton(l10n)],
      );
    }
    if (info['numberLinkedElsewhere'] == true) {
      return _message(
        context,
        title: l10n.whatsappLinkElsewhereTitle,
        body: l10n.whatsappLinkElsewhere(_last4),
        actions: [_closeButton(l10n)],
      );
    }
    final oldLast4 = info['accountLinkedLast4'];
    if (oldLast4 is String && oldLast4.isNotEmpty) {
      if (_phase == _Phase.keptOld) {
        return _message(
          context,
          title: l10n.whatsappLinkKeptOldTitle,
          body: l10n.whatsappLinkKeptOld(oldLast4, _last4),
          actions: [_closeButton(l10n)],
        );
      }
      return _message(
        context,
        title: l10n.whatsappLinkHasOtherTitle,
        body: l10n.whatsappLinkHasOther(oldLast4, _last4),
        actions: [
          FilledButton(
            key: const Key('whatsapp-link-unlink-old'),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: _busy ? null : _unlinkOld,
            child: Text(l10n.whatsappLinkUnlinkOld(oldLast4)),
          ),
          OutlinedButton(
            key: const Key('whatsapp-link-keep-old'),
            onPressed: _busy
                ? null
                : () => setState(() => _phase = _Phase.keptOld),
            child: Text(l10n.whatsappLinkKeepOld),
          ),
        ],
      );
    }
    return _confirmCard(context, l10n);
  }

  Widget _header(BuildContext context, String title) {
    return Row(
      children: [
        const WhatsAppBrandIcon(size: 36),
        const SizedBox(width: 12),
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
      ],
    );
  }

  Widget _closeButton(AppLocalizations l10n) =>
      OutlinedButton(onPressed: _close, child: Text(l10n.done));

  Widget _message(
    BuildContext context, {
    required String title,
    required String body,
    bool isError = false,
    List<Widget> actions = const [],
  }) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(context, title),
        const SizedBox(height: 16),
        Text(
          body,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: isError ? theme.colorScheme.error : null,
          ),
        ),
        if (_error != null && !isError) ...[
          const SizedBox(height: 12),
          Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
        ],
        for (final action in actions) ...[
          const SizedBox(height: 12),
          action,
        ],
      ],
    );
  }

  Widget _confirmCard(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final name = widget.accountName;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(context, l10n.whatsappLinkScreenTitle),
        if (name != null && name.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(l10n.whatsappLinkFor(name), style: theme.textTheme.bodyMedium),
        ],
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.5,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Text(
                l10n.whatsappLinkNumberLabel,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 4),
              Text(
                '•••• ••$_last4',
                key: const Key('whatsapp-link-number'),
                style: theme.textTheme.headlineSmall,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.amber.withValues(alpha: 0.15),
            border: Border.all(color: Colors.amber.withValues(alpha: 0.5)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(l10n.whatsappLinkWarning, style: theme.textTheme.bodyMedium),
        ),
        const SizedBox(height: 8),
        CheckboxListTile(
          key: const Key('whatsapp-link-consent'),
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: _consent,
          onChanged: _busy
              ? null
              : (value) => setState(() => _consent = value ?? false),
          title: Text(l10n.whatsappLinkConsent, style: theme.textTheme.bodyMedium),
        ),
        Text(l10n.whatsappDisclosure, style: theme.textTheme.bodySmall),
        Wrap(
          spacing: 4,
          children: [
            TextButton(
              onPressed: () =>
                  _open(Uri.parse('https://wreadom.in/privacy?open=web')),
              child: Text(l10n.whatsappPrivacyLink),
            ),
            TextButton(
              onPressed: () =>
                  _open(Uri.parse('https://wreadom.in/terms?open=web')),
              child: Text(l10n.whatsappTermsLink),
            ),
          ],
        ),
        if (_error != null) ...[
          const SizedBox(height: 8),
          Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
        ],
        const SizedBox(height: 12),
        FilledButton(
          key: const Key('whatsapp-link-confirm'),
          onPressed: !_consent || _busy ? null : _confirm,
          child: _busy
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.whatsappLinkConfirm),
        ),
      ],
    );
  }

  Widget _doneCard(BuildContext context, AppLocalizations l10n) {
    final bot = (widget.botNumber ?? EnvConfig.whatsappBotNumber).replaceAll(
      RegExp(r'\D'),
      '',
    );
    return _message(
      context,
      title: l10n.whatsappLinkDoneTitle,
      body: l10n.whatsappLinkDoneMessage(_last4),
      actions: [
        if (bot.isNotEmpty)
          FilledButton.icon(
            key: const Key('whatsapp-link-return'),
            style: FilledButton.styleFrom(
              backgroundColor: WhatsAppBrandIcon.brandGreen,
              foregroundColor: Colors.white,
            ),
            onPressed: () => _open(Uri.parse('https://wa.me/$bot')),
            icon: const Icon(Icons.chat),
            label: Text(l10n.whatsappLinkReturn),
          ),
        OutlinedButton(
          key: const Key('whatsapp-link-done'),
          onPressed: _close,
          child: Text(l10n.done),
        ),
      ],
    );
  }
}
