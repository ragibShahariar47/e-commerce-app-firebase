import 'package:ecommerce_app/src/constants/test_products.dart';
import 'package:ecommerce_app/src/models/product.dart';
import 'package:ecommerce_app/src/utils/delay.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FakeProductRepository {
  FakeProductRepository({this.addDelay = true});
  final bool addDelay;
  final List<Product> _products = kTestProducts;

  List<Product> getProductList() {
    return _products;
  }

  Product? getProduct(String id) {
    return _getProduct(_products, id);
  }

  Future<List<Product>> fetchProducts() async {
    await delay(addDelay);
    return Future.value(_products);
  }

  Stream<List<Product>> watchProducts() async* {
    await delay(addDelay);
    yield _products;
  }

  Stream<Product?> watchProduct(String id) {
    return watchProducts().map((products) => _getProduct(products, id));
  }

  static Product? _getProduct(List<Product> products, String id) {
    try {
      return products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }
}

final fakeProductRepositoryProvider = Provider<FakeProductRepository>((ref) {
  return FakeProductRepository();
});

final getProductListProvider = Provider<List<Product>>((ref) {
  final repo = ref.watch(fakeProductRepositoryProvider);
  return repo.getProductList();
});

final getProductProvider =
    Provider.family.autoDispose<Product, String>((ref, id) {
  final repo = ref.watch(fakeProductRepositoryProvider);
  return repo.getProduct(id)!;
});
