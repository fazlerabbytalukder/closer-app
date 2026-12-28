/// App-wide feature switches.
abstract final class AppConfig {
  /// What Duosy is, with the button to get it: for anything shared outside.
  static const siteUrl = 'https://duosy-f5bc2.web.app';

  /// The legal pages, from the `web` folder.
  static final privacyUrl = Uri.parse('https://duosy-f5bc2.web.app/privacy');
  static final termsUrl = Uri.parse('https://duosy-f5bc2.web.app/terms');

  /// Duosy Plus subscription, paywall, free-tier limits and ads.
  ///
  /// While false, everything is free and unlimited: no paywall, no ad slots,
  /// no locked themes/packs/stickers, no send or countdown limits. All the
  /// monetization code stays in place; flip this to true (and the matching
  /// `MONETIZATION_ENABLED` in functions/src/common.ts) when RevenueCat and
  /// AdMob are set up.
  static const monetizationEnabled = false;

  /// Rewarded ads ("watch an ad for +3 sends", "try a theme for 24 h").
  /// Off: there is no ad network in the app (the privacy policy says Duosy
  /// shows no ads), and `Ads.showRewarded` is only a simulation. Turn on
  /// only with real AdMob ads and an updated privacy policy.
  static const adsEnabled = false;

  /// Audio calls. Off for the launch: they come back later (with video)
  /// once enough couples subscribe. While off, no Call buttons, no
  /// "calls can't pop up" prompts, and the server refuses calls (keep in
  /// sync with `CALLS_ENABLED` in functions/src/common.ts). Turning them
  /// on also needs the call permissions back in AndroidManifest.xml, the
  /// Plus line on the paywall, and calls in the privacy policy and terms.
  static const callsEnabled = false;
}
