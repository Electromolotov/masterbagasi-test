import 'package:get/get.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
  var images = <String>[].obs;
  var variants = <ProductVariant>[].obs;
  var selectedSize = ''.obs;
  var selectedColor = ''.obs;
  var selectedVariant = Rxn<ProductVariant>();

  @override
  void onInit() {
    super.onInit();
    loadMockDetail();
  }

  void loadMockDetail() {
    images.value = [
      'https://asset-3s.3second.co.id/p/product/110032412HT_1.JPG?width=800',
      'https://asset-3s.3second.co.id/p/product/158032412KN_1.JPG?width=800',
    ];

    variants.value = [
      ProductVariant(
        id: 'v1',
        color: 'Hitam',
        size: 'S',
        price: 140000,
        weight: 0.2,
        sku: 'MBP-123-221-111',
        url: 'https://asset-3s.3second.co.id/p/product/113052312HT_1.JPG?width=800',
      ),
      ProductVariant(
        id: 'v2',
        color: 'Hitam',
        size: 'M',
        price: 120000,
        weight: 0.4,
        sku: 'MBP-123-456',
        url: 'https://asset-3s.3second.co.id/p/product/156072312HT_1.JPG?width=800',
      ),
      ProductVariant(
        id: 'v3',
        color: 'Merah',
        size: 'L',
        price: 150000,
        weight: 0.5,
        sku: 'MBP-123-111',
        url: 'https://asset-3s.3second.co.id/p/product/K04012412MR_1.JPG?width=800',
      ),
    ];
  }

  void selectVariant(String color, String size) {
    selectedColor.value = color;
    selectedSize.value = size;
    selectedVariant.value = variants.firstWhereOrNull(
      (v) => v.color == color && v.size == size,
    );
  }
}
