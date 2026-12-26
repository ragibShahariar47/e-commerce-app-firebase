import 'package:ecommerce_app/src/constants/test_products.dart';
import 'package:ecommerce_app/src/features/products_list/data/fake_product_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  FakeProductRepository makeProductRepository() =>
      FakeProductRepository(addDelay: false);
  group('fakeProductRepository', () {
    test('get product list', () {
      final productRepository = makeProductRepository();
      expect(productRepository.getProductList(), kTestProducts);
    });

    test('get product with the id 1', () {
      final productRepository = makeProductRepository();
      expect(productRepository.getProduct('1'), kTestProducts[0]);
    });

    test('get null with prodcut id 100', () {
      final productRepository = makeProductRepository();
      expect(productRepository.getProduct('100'), null);
    });

    test('fetch products returns product list', () async {
      final productRepository = makeProductRepository();
      expect(await productRepository.fetchProducts(), kTestProducts);
    });

    test('watch products emits product list', () {
      final productRepository = makeProductRepository();
      expect(productRepository.watchProducts(), emits(kTestProducts));
    });

    test("watch product('1') emits kTestProducts[0]", () {
      final productRepository = makeProductRepository();
      expect(productRepository.watchProduct('1'), emits(kTestProducts[0]));
    });
  });
}
