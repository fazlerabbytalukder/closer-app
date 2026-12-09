/// App-wide feature switches.
abstract final class AppConfig {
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
}
