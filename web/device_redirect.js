(function () {
  const hostname = window.location.hostname;
  const stayOnWebKey = 'wreadom_stay_on_web';
  const playStoreUrl =
    'https://play.google.com/store/apps/details?id=in.wreadom.app';

  // Older builds saved the "stay on web" choice in localStorage with no
  // expiry, which silently disabled the Android redirect on that browser for
  // good. Drop that legacy flag so those visitors get redirected again.
  try {
    window.localStorage.removeItem(stayOnWebKey);
  } catch (_) {
    // Storage may be unavailable (private mode, blocked cookies).
  }

  // Android users can opt into the web app with ?stay=1. The choice lasts for
  // this browser session only, so internal navigation does not redirect them
  // but a later visit does. ?stay=0 clears the choice straight away.
  const params = new URLSearchParams(window.location.search);
  const stayParam = params.get('stay');
  try {
    if (stayParam === '0') {
      window.sessionStorage.removeItem(stayOnWebKey);
    } else if (stayParam === '1') {
      window.sessionStorage.setItem(stayOnWebKey, '1');
      return;
    } else if (window.sessionStorage.getItem(stayOnWebKey) === '1') {
      return;
    }
  } catch (_) {
    // Without storage, ?stay=1 still keeps the current page open.
    if (stayParam === '1') return;
  }

  // Skip redirection when running locally on localhost, 127.0.0.1, or local subnet IPs
  const isLocalHost =
    hostname === 'localhost' ||
    hostname === '127.0.0.1' ||
    hostname === '0.0.0.0' ||
    hostname.startsWith('192.168.') ||
    hostname.startsWith('10.') ||
    hostname.endsWith('.local');

  if (isLocalHost) {
    return;
  }

  const userAgent = navigator.userAgent || '';

  // 1. Apple devices (iPhone, iPad, iPod, iPadOS) -> Allow access to mobile web app
  const isIOS = /iPhone|iPad|iPod/.test(userAgent);
  const isIPadOS = navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1;
  const isAppleDevice = isIOS || isIPadOS;

  if (isAppleDevice) {
    return;
  }

  // 2. Android devices -> open the installed app on the same page, otherwise
  // the Play Store listing.
  const isAndroid = /Android/i.test(userAgent);
  if (isAndroid) {
    // In-app browsers (Instagram, Facebook, other WebViews) cannot open
    // intent:// links and show an error page instead, so send them straight
    // to the Play Store.
    const isInAppWebView = /; wv\)|FBAN|FBAV|Instagram|Line\//i.test(userAgent);
    if (isInAppWebView) {
      window.location.replace(playStoreUrl);
      return;
    }

    // The app handles https://wreadom.in links (see AndroidManifest.xml), so
    // ask Chrome to open the same path there. Chrome falls back to the Play
    // Store when the app is not installed. The hash (e.g. /#/book/123) is
    // kept: Android's Intent.parseUri splits on the last '#', so an earlier
    // '#' stays part of the link the app receives.
    params.delete('stay');
    const query = params.toString();
    const appPath =
      window.location.pathname + (query ? '?' + query : '') +
      window.location.hash;
    const intentUrl =
      'intent://wreadom.in' + appPath +
      '#Intent;scheme=https;package=in.wreadom.app;' +
      'S.browser_fallback_url=' + encodeURIComponent(playStoreUrl) + ';end';
    window.location.replace(intentUrl);
    return;
  }

  // 3. Desktop / non-mobile devices -> Redirect to main site wreadom.in
  const targetUrl = 'https://wreadom.in' + window.location.pathname + window.location.search + window.location.hash;
  window.location.replace(targetUrl);
})();
