import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:librebook_flutter/src/config/env_config.dart';
import 'package:librebook_flutter/src/localization/generated/app_localizations.dart';

import '../../widgets/glass_surface.dart';
import '../../widgets/whatsapp_brand_icon.dart';

/// Profile settings → "Publish from WhatsApp": one compact row (icon, linked
/// number or "Add WhatsApp number", Link / Unlink). Either button opens a
/// sheet with the details: how linking works and a button that opens the bot
/// chat, or the linked number with Remove, plus the disclosure and policies.
///
/// Reads `users/{uid}/private/account.whatsapp` (owner-only; written by the
/// `confirmWhatsAppLink` function) and removes it with the `unlinkWhatsApp`
/// callable. Linking sends "जोड़ें" to the bot, which replies with a one-time
/// link page on wreadom.in (opened in the browser via `open=web`). The status
/// is re-read when the app resumes, so it updates after linking in WhatsApp.
class WhatsAppSettingsSection extends StatefulWidget {
  const WhatsAppSettingsSection({
    super.key,
    required this.userId,
    this.firestore,
    this.functions,
    this.botNumber,
  });

  final String userId;
  final FirebaseFirestore? firestore;
  final FirebaseFunctions? functions;

  /// Overrides [EnvConfig.whatsappBotNumber] (tests).
  final String? botNumber;

  /// Prefilled message the bot answers with the linking link.
  static const connectText = 'जोड़ें';

  @override
  State<WhatsAppSettingsSection> createState() =>
      _WhatsAppSettingsSectionState();
}

enum _SheetAction { remove }

class _WhatsAppSettingsSectionState extends State<WhatsAppSettingsSection>
    with WidgetsBindingObserver {
  Map<String, dynamic>? _link;
  bool _loading = true;
  bool _removing = false;

  FirebaseFirestore get _db => widget.firestore ?? FirebaseFirestore.instance;
  FirebaseFunctions get _functions =>
      widget.functions ?? FirebaseFunctions.instance;

  String get _botNumber => (widget.botNumber ?? EnvConfig.whatsappBotNumber)
      .replaceAll(RegExp(r'\D'), '');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back from WhatsApp / the link page: pick up a new or removed link.
    if (state == AppLifecycleState.resumed) _load(silent: true);
  }

  Future<void> _load({bool silent = false}) async {
    if (!silent) setState(() => _loading = true);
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
      if (mounted && !silent) setState(() => _link = null);
    } finally {
      if (mounted && !silent) setState(() => _loading = false);
    }
  }

  Uri? get _connectUri => _botNumber.isEmpty
      ? null
      : Uri.parse(
          'https://wa.me/$_botNumber?text=${Uri.encodeComponent(WhatsAppSettingsSection.connectText)}',
        );

  Uri? get _chatUri =>
      _botNumber.isEmpty ? null : Uri.parse('https://wa.me/$_botNumber');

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
            key: const Key('whatsapp-remove-confirm'),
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

  Future<void> _showDetails(AppLocalizations l10n) async {
    final action = await showModalBottomSheet<_SheetAction>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) => _DetailsSheet(
        link: _link,
        numberText: _link == null ? null : _numberText(_link!),
        linkedDate: _link == null ? null : _linkedDate(context, _link!),
        connectUri: _connectUri,
        chatUri: _chatUri,
        onOpen: (uri) {
          Navigator.pop(sheetContext);
          _open(uri);
        },
        onRemove: () => Navigator.pop(sheetContext, _SheetAction.remove),
      ),
    );
    if (action == _SheetAction.remove && mounted) await _remove(l10n);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final link = _link;
    final busy = _loading || _removing;

    return GlassSurface(
      strong: true,
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: busy ? null : () => _showDetails(l10n),
        child: Row(
          children: [
            const WhatsAppBrandIcon(size: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.whatsappSettingsTitle,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  if (!_loading)
                    Text(
                      link != null ? _numberText(link) : l10n.whatsappAddNumber,
                      key: const Key('whatsapp-status'),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (busy)
              const SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else if (link != null)
              OutlinedButton(
                key: const Key('whatsapp-unlink'),
                onPressed: () => _showDetails(l10n),
                child: Text(l10n.whatsappUnlinkButton),
              )
            else
              FilledButton(
                key: const Key('whatsapp-link'),
                onPressed: () => _showDetails(l10n),
                child: Text(l10n.whatsappLinkButton),
              ),
          ],
        ),
      ),
    );
  }
}

class _DetailsSheet extends StatelessWidget {
  const _DetailsSheet({
    required this.link,
    required this.numberText,
    required this.linkedDate,
    required this.connectUri,
    required this.chatUri,
    required this.onOpen,
    required this.onRemove,
  });

  final Map<String, dynamic>? link;
  final String? numberText;
  final String? linkedDate;
  final Uri? connectUri;
  final Uri? chatUri;
  final ValueChanged<Uri> onOpen;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final linked = link != null;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const WhatsAppBrandIcon(size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.whatsappSettingsTitle,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(l10n.whatsappSettingsIntro, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 20),
            if (linked) ...[
              Text(l10n.whatsappLinkedNumber, style: theme.textTheme.labelMedium),
              const SizedBox(height: 4),
              Text(
                numberText!,
                key: const Key('whatsapp-linked-number'),
                style: theme.textTheme.titleLarge,
              ),
              if (linkedDate != null)
                Text(
                  l10n.whatsappLinkedSince(linkedDate!),
                  style: theme.textTheme.bodySmall,
                ),
              const SizedBox(height: 16),
              Row(
                children: [
                  if (chatUri != null) ...[
                    Expanded(
                      child: FilledButton(
                        onPressed: () => onOpen(chatUri!),
                        child: Text(l10n.whatsappOpenButton),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: OutlinedButton(
                      key: const Key('whatsapp-remove'),
                      onPressed: onRemove,
                      child: Text(l10n.whatsappRemoveButton),
                    ),
                  ),
                ],
              ),
            ] else ...[
              Text(l10n.whatsappNotLinked, style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              Text(l10n.whatsappConnectSteps, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 16),
              if (connectUri != null)
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    key: const Key('whatsapp-connect'),
                    style: FilledButton.styleFrom(
                      backgroundColor: WhatsAppBrandIcon.brandGreen,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => onOpen(connectUri!),
                    icon: const Icon(Icons.chat),
                    label: Text(l10n.whatsappConnectButton),
                  ),
                )
              else
                Text(l10n.whatsappComingSoon, style: theme.textTheme.bodySmall),
            ],
            const SizedBox(height: 16),
            Text(l10n.whatsappDisclosure, style: theme.textTheme.bodySmall),
            Wrap(
              spacing: 4,
              children: [
                TextButton(
                  onPressed: () =>
                      onOpen(Uri.parse('https://wreadom.in/privacy?open=web')),
                  child: Text(l10n.whatsappPrivacyLink),
                ),
                TextButton(
                  onPressed: () =>
                      onOpen(Uri.parse('https://wreadom.in/terms?open=web')),
                  child: Text(l10n.whatsappTermsLink),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
