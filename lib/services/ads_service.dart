import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdsService {
  // Google test rewarded ad unit ID — replace with real ID before publishing
  static const String _rewardedAdUnitId =
      'ca-app-pub-3940256099942544/5224354917';

  RewardedAd? _rewardedAd;
  bool _isLoading = false;

  Future<void> initialize() async {
    await MobileAds.instance.initialize();
    await _loadAd();
  }

  Future<void> _loadAd() async {
    if (_isLoading) return;
    _isLoading = true;
    await RewardedAd.load(
      adUnitId: _rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isLoading = false;
        },
        onAdFailedToLoad: (error) {
          _isLoading = false;
        },
      ),
    );
  }

  /// Shows a rewarded ad. Calls [onRewarded] with 2 pearls if user completes
  /// the ad. Reloads the next ad automatically after show.
  Future<void> showAd({required void Function(int pearls) onRewarded}) async {
    if (_rewardedAd == null) {
      await _loadAd();
      return;
    }
    _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _rewardedAd = null;
        _loadAd();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _rewardedAd = null;
        _loadAd();
      },
    );
    await _rewardedAd!.show(
      onUserEarnedReward: (ad, reward) {
        onRewarded(2);
      },
    );
  }

  bool get isAdReady => _rewardedAd != null;

  void dispose() {
    _rewardedAd?.dispose();
  }
}
