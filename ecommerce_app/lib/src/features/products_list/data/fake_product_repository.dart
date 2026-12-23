import 'package:ecommerce_app/src/constants/test_products.dart';
import 'package:ecommerce_app/src/models/product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FakeProductRepository {
  final List<Product> _products = kTestProducts;

  List<Product> getProductList() {
    return _products;
  }

  Product? getProduct(String id) {
    return _products.firstWhere((product) => product.id == id);
  }

  Future<List<Product>> fetchProducts() {
    return Future.value(_products);
  }

  Stream<List<Product>> watchProducts() {
    return Stream.value(_products);
  }

  Stream<Product?> watchProduct(String id) {
    return watchProducts()
        .map((products) => products.firstWhere((product) => product.id == id));
  }
}

final fakeProductRepositoryProvider = Provider<FakeProductRepository>((ref) {
  return FakeProductRepository();
});

final getProductListProvider = Provider<List<Product>>((ref) {
  final repo = ref.watch(fakeProductRepositoryProvider);
  return repo.getProductList();
});

final getProductProvider = Provider.family.autoDispose<Product, String>((ref, id) {
  final repo = ref.watch(fakeProductRepositoryProvider);
  return repo.getProduct(id)!;
} );
