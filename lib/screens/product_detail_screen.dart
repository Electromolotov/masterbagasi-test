import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product Detail")),
      body: Obx(() {
        final variant = controller.selectedVariant.value;
        final variantFound = variant != null;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Image Carousel
            CarouselSlider(
              options: CarouselOptions(height: 300.0, autoPlay: false),
              items: [
                ...controller.images
                    .map((img) => Image.network(img, fit: BoxFit.cover)),
                ...controller.variants
                    .map((v) => Image.network(v.url, fit: BoxFit.cover))
              ],
            ),
            const SizedBox(height: 16),
            // Harga & Berat
            Text(
              variantFound ? "Rp${variant.price}" : "Variant tidak ditemukan",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            if (variantFound)
              Text("${variant.weight} Kg",
                  style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 8),
            // Nama Produk
            const Text(
                "3Second - Regular Fit Basic Logo Script Ultra Absorb T Shirt Short Sleeve"),
            const SizedBox(height: 16),
            // Variant Selectors
            const Text("Opsi 1"),
            Wrap(
              children: ["Hitam", "Merah"].map((color) {
                final selected = controller.selectedColor.value == color;
                return ChoiceChip(
                  label: Text(color),
                  selected: selected,
                  onSelected: (_) {
                    controller.selectVariant(
                        color, controller.selectedSize.value);
                  },
                );
              }).toList(),
            ),
            SizedBox(height: 12),
            Text("Opsi 2"),
            Wrap(
              children: ["S", "M", "L"].map((size) {
                final selected = controller.selectedSize.value == size;
                return ChoiceChip(
                  label: Text(size),
                  selected: selected,
                  onSelected: (_) {
                    controller.selectVariant(
                        controller.selectedColor.value, size);
                  },
                );
              }).toList(),
            ),
            SizedBox(height: 16),
            // Tombol Aksi
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: variantFound ? () {} : null,
                    child: Text("Beli Langsung"),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: variantFound ? () {} : null,
                    child: Text("Keranjang"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            // Info Detail Produk
            Text("Detail Produk",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Table(
              children: [
                TableRow(children: [
                  Text("Sertifikasi:"),
                  Text("-"),
                ]),
                TableRow(children: [
                  Text("Kategori:"),
                  Text("Fesyen"),
                ]),
                TableRow(children: [
                  Text("Brand:"),
                  Text("3Second"),
                ]),
                if (variantFound)
                  TableRow(children: [
                    Text("SKU:"),
                    Text(variant.sku),
                  ]),
              ],
            ),
            SizedBox(height: 16),
            const Text(
              "Dapatkan kenyamanan abadi dengan kaos original 3second yang timeless ini, "
              "pilihan sempurna untuk menemani setiap aktivitasmu. Dibuat dari 100% katun berkualitas tinggi...",
              style: TextStyle(fontSize: 14),
            )
          ],
        );
      }),
    );
  }
}
