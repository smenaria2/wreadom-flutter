import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:librebook_flutter/src/config/env_config.dart';
import 'package:librebook_flutter/src/localization/generated/app_localizations.dart';

import '../../widgets/glass_surface.dart';

/// Profile settings → WhatsApp: connect a number to publish from WhatsApp,
/// or see and remove the linked number. Mirrors the web
/// `components/WhatsAppSettingsPanel.tsx`.
///
/// Reads `users/{uid}/private/account.whatsapp` (owner-only; written by the
/// `confirmWhatsAppLink` function) and removes it with the `unlinkWhatsApp`
/// callable. Connecting sends "जोड़ें" to the bot, which replies with a
/// one-time link page on wreadom.in (opened in the browser via `open=web`).
class WhatsAppSettingsSection extends StatefulWidget {
  const WhatsAppSettingsSection({
    super.key,
    required this.userId,
    this.firestore,
    this.functions,
  });

  final String userId;
  final FirebaseFirestore? firestore;
  final FirebaseFunctions? functions;

  /// Prefilled message the bot answers with the linking link.
  static const connectText = 'जोड़ें';

  @override
  State<WhatsAppSettingsSection> createState() =>
      _WhatsAppSettingsSectionState();
}

class _WhatsAppSettingsSectionState extends State<WhatsAppSettingsSection> {
  Map<String, dynamic>? _link;
  bool _loading = true;
  bool _removing = false;

  FirebaseFirestore get _db => widget.firestore ?? FirebaseFirestore.instance;
  FirebaseFunctions get _functions =>
      widget.functions ?? FirebaseFunctions.instance;

  String get _botNumber =>
      EnvConfig.whatsappBotNumber.replaceAll(RegExp(r'\D'), '');

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final snap = await _db
          .collection('users')
          .doc(widget.userId)
          .collection('private')
          .doc('account')
          .get();
      final raw = snap.data()?['whatsapp'];
      final link = raw is Map ? Map<String, dynamic>.from(raw) : null;
      final hasNumber =
          link != null && (link['phone'] != null || link['last4'] != null);
      if (mounted) setState(() => _link = hasNumber ? link : null);
    } catch (error) {
      debugPrint('WhatsApp link status failed: $error');
      if (mounted) setState(() => _link = null);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Uri? get _connectUri => _botNumber.isEmpty
      ? null
      : Uri.parse(
          'https://wa.me/$_botNumber?text=${Uri.encodeComponent(WhatsAppSettingsSection.connectText)}',
        );

  Future<void> _open(Uri uri) async {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> _remove(AppLocalizations l10n) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.whatsappRemoveTitle),
        content: Text(l10n.whatsappRemoveMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.whatsappRemoveButton),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _removing = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await _functions.httpsCallable('unlinkWhatsApp').call(<String, dynamic>{});
      if (mounted) setState(() => _link = null);
      messenger.showSnackBar(SnackBar(content: Text(l10n.whatsappRemoved)));
    } catch (error) {
      debugPrint('WhatsApp unlink failed: $error');
      messenger.showSnackBar(SnackBar(content: Text(l10n.whatsappRemoveFailed)));
    } finally {
      if (mounted) setState(() => _removing = false);
    }
  }

  String _numberText(Map<String, dynamic> link) {
    final phone = link['phone'];
    if (phone is String && phone.isNotEmpty) return phone;
    return '•••• ••${link['last4'] ?? ''}';
  }

  String? _linkedDate(BuildContext context, Map<String, dynamic> link) {
    final at = link['linkedAt'];
    if (at is! num) return null;
    final date = DateTime.fromMillisecondsSinceEpoch(at.toInt());
    return MaterialLocalizations.of(context).formatMediumDate(date);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final connectUri = _connectUri;
    final link = _link;

    return GlassSurface(
      strong: true,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.whatsappSettingsTitle, style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(l10n.whatsappSettingsIntro, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 16),
          if (_loading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: CircularProgressIndicator(),
              ),
            )
          else if (link != null) ...[
            Text(l10n.whatsappLinkedNumber, style: theme.textTheme.labelMedium),
            const SizedBox(height: 4),
            Text(
              _numberText(link),
              key: const Key('whatsapp-linked-number'),
              style: theme.textTheme.titleLarge,
            ),
            if (_linkedDate(context, link) != null)
              Text(
                l10n.whatsappLinkedSince(_linkedDate(context, link)!),
                style: theme.textTheme.bodySmall,
              ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (connectUri != null)
                  FilledButton(
                    onPressed: () => _open(Uri.parse('https://wa.me/$_botNumber')),
                    child: Text(l10n.whatsappOpenButton),
                  ),
                OutlinedButton(
                  key: const Key('whatsapp-remove'),
                  onPressed: _removing ? null : () => _remove(l10n),
                  child: Text(l10n.whatsappRemoveButton),
                ),
              ],
            ),
          ] else ...[
            Text(l10n.whatsappNotLinked, style: theme.textTheme.titleSmall),
            const SizedBox(height: 6),
            Text(l10n.whatsappConnectSteps, style: theme.textTheme.bodySmall),
            const SizedBox(height: 12),
            if (connectUri != null)
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  key: const Key('whatsapp-connect'),
                  onPressed: () => _open(connectUri),
                  child: Text(l10n.whatsappConnectButton),
                ),
              )
            else
              Text(l10n.whatsappComingSoon, style: theme.textTheme.bodySmall),
          ],
          const SizedBox(height: 12),
          Text(l10n.whatsappDisclosure, style: theme.textTheme.bodySmall),
          Wrap(
            spacing: 4,
            children: [
              TextButton(
                onPressed: () => _open(Uri.parse('https://wreadom.in/privacy?open=web')),
                child: Text(l10n.whatsappPrivacyLink),
              ),
              TextButton(
                onPressed: () => _open(Uri.parse('https://wreadom.in/terms?open=web')),
                child: Text(l10n.whatsappTermsLink),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
