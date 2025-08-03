import 'package:get/get.dart';
import '../models/banner_model.dart';
import '../models/brand_model.dart';

class HomeController extends GetxController {
  var banners = <BannerModel>[].obs;
  var brands = <BrandModel>[].obs;
  var viralProducts = [].obs;

  @override
  void onInit() {
    super.onInit();
    loadMockData();
  }

  void loadMockData() {
    // Mock data dari PDF
    banners.value = [
      BannerModel(
        id: '1',
        title: 'Black Friday 70%',
        url: 'https://img.freepik.com/free-vector/horizontal-banner-template-black-friday-sales_23-2150867247.jpg',
      ),
      BannerModel(
        id: '2',
        title: 'Sale 50%',
        url: 'https://static.vecteezy.com/system/resources/previews/017/128/530/non_2x/3d-sale-template-promo-banner-with-50-off-discount-special-offer-and-percentage-sign-vector.jpg',
      ),
      BannerModel(
        id: '3',
        title: 'Flash Sale',
        url: 'https://www.shutterstock.com/image-vector/flash-sale-promotion-banner-25-600nw-2159885029.jpg',
      ),
    ];

    brands.value = [
      BrandModel(
        brandId: 'b1',
        name: 'Siap Saji',
        category: 'Siap Saji Ala Kaki Lima',
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3EVTI1g8FvM2ay9GHkQHYmy8QaNVDQemLBg&s',
        background: 'https://img.freepik.com/premium-vector/white-abstract-pattern-background-with-futuristic-modern-style-concept_7505-2300.jpg',
      ),
      BrandModel(
        brandId: 'b2',
        name: 'ABC',
        category: 'Bumbu Dapur',
        imageUrl: 'https://assets.tryandreview.com/uploads/images/brands/brand_logo_g95w34pdzs1w.jpg',
        background: 'https://img.freepik.com/premium-vector/white-abstract-pattern-background-with-futuristic-modern-style-concept_7505-2300.jpg',
      ),
    ];

    viralProducts.value = [
      {
        "product_id": "pd1-abcdefg",
        "name": "3Second T-Shirt",
        "image_url": "https://asset-3s.3second.co.id/p/product/113052312HT_1.JPG?width=800",
        "price": 222000
      }
    ];
  }
}
