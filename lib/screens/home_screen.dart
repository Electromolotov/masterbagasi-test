import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../controllers/home_controller.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:  AppBar(title: const Text("Masterbagasi")),
      body: Obx(() => ListView(
            children: [
              // Banner Carousel
              CarouselSlider(
                options: CarouselOptions(height: 160.0, autoPlay: true),
                items: controller.banners.map((b) {
                  return Builder(
                    builder: (BuildContext context) {
                      return Image.network(b.url, fit: BoxFit.cover, width: double.infinity);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 10),
              // Brand Asli Indonesia
              const Padding(
                padding:  EdgeInsets.symmetric(horizontal: 10.0),
                child:  Text("Brand Asli Indonesia", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.brands.length,
                  itemBuilder: (context, index) {
                    final brand = controller.brands[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6.0),
                      child: Column(
                        children: [
                          CircleAvatar(backgroundImage: NetworkImage(brand.imageUrl), radius: 25),
                          const SizedBox(height: 4),
                          Text(brand.name, style: TextStyle(fontSize: 12))
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              // Lagi Viral
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.0),
                child: Text("Lagi Viral", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.viralProducts.length,
                  itemBuilder: (context, index) {
                    final p = controller.viralProducts[index];
                    return GestureDetector(
                      onTap: () {
                        Get.to(() => ProductDetailScreen());
                      },
                      child: Container(
                        width: 100,
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        child: Column(
                          children: [
                            Image.network(p['image_url'], height: 70, width: 70),
                            const SizedBox(height: 5),
                            Text(p['name'], style: TextStyle(fontSize: 12), maxLines: 1),
                            Text("Rp${p['price']}", style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          )),
    );
  }
}
