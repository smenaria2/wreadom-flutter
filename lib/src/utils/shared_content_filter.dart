/// Hosts whose links the app opens itself (Android App Links, see the
/// `wreadom.in` VIEW intent filter in AndroidManifest.xml).
const _appLinkHosts = {'wreadom.in', 'www.wreadom.in'};

/// True when a "shared" value is really just a wreadom.in link being opened.
///
/// `receive_sharing_intent` reports every ACTION_VIEW intent — i.e. tapping
/// any wreadom.in link, such as the WhatsApp linking page — as a shared URL.
/// Those are deep links already routed by the app-link handler; treating them
/// as shares opened the writer pad and saved the link as a new draft.
bool isAppDeepLinkShare(String? value) {
  final text = value?.trim();
  if (text == null || text.isEmpty || text.contains(RegExp(r'\s'))) {
    return false;
  }
  final uri = Uri.tryParse(text);
  if (uri == null) return false;
  if (uri.scheme != 'https' && uri.scheme != 'http') return false;
  return _appLinkHosts.contains(uri.host.toLowerCase());
}
