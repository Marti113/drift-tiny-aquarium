import 'dart:async';

import 'package:in_app_purchase/in_app_purchase.dart';

class PearlPack {
  final String productId;
  final int pearlAmount;
  final String label;

  const PearlPack({
    required this.productId,
    required this.pearlAmount,
    required this.label,
  });
}

class IapService {
  static const List<PearlPack> pearlPacks = [
    PearlPack(productId: 'pearls_10', pearlAmount: 10, label: '10 Pearls'),
    PearlPack(productId: 'pearls_50', pearlAmount: 50, label: '50 Pearls'),
    PearlPack(productId: 'pearls_120', pearlAmount: 120, label: '120 Pearls'),
  ];

  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  List<ProductDetails> _products = [];

  Future<void> initialize(void Function(int pearls) onPearlsGranted) async {
    final available = await _iap.isAvailable();
    if (!available) return;

    _subscription = _iap.purchaseStream.listen((purchases) {
      for (final purchase in purchases) {
        _handlePurchase(purchase, onPearlsGranted);
      }
    });

    final ids = pearlPacks.map((p) => p.productId).toSet();
    final response = await _iap.queryProductDetails(ids);
    _products = response.productDetails;
  }

  void _handlePurchase(
      PurchaseDetails purchase, void Function(int) onPearlsGranted) {
    if (purchase.status == PurchaseStatus.purchased ||
        purchase.status == PurchaseStatus.restored) {
      final pack = pearlPacks.firstWhere(
          (p) => p.productId == purchase.productID,
          orElse: () =>
              const PearlPack(productId: '', pearlAmount: 0, label: ''));
      if (pack.pearlAmount > 0) {
        onPearlsGranted(pack.pearlAmount);
      }
      if (purchase.pendingCompletePurchase) {
        _iap.completePurchase(purchase);
      }
    }
  }

  Future<void> buyPearls(String productId) async {
    final product = _products.firstWhere((p) => p.id == productId,
        orElse: () => throw Exception('Product $productId not found'));
    final param = PurchaseParam(productDetails: product);
    await _iap.buyConsumable(purchaseParam: param);
  }

  void dispose() {
    _subscription?.cancel();
  }
}
