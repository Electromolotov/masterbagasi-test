class ProductAsset {
  final String url;
  final bool isMain;

  ProductAsset({required this.url, required this.isMain});

  factory ProductAsset.fromJson(Map<String, dynamic> json) {
    return ProductAsset(
      url: json['url'],
      isMain: json['is_main_image'],
    );
  }
}

class ProductVariant {
  final String id;
  final String color;
  final String size;
  final int price;
  final double weight;
  final String sku;
  final String url;

  ProductVariant({
    required this.id,
    required this.color,
    required this.size,
    required this.price,
    required this.weight,
    required this.sku,
    required this.url,
  });

  factory ProductVariant.fromJson(Map<String, dynamic> json) {
    return ProductVariant(
      id: json['id'],
      color: json['color_variant'],
      size: json['size_variant'],
      price: json['selling_price'],
      weight: json['weight'].toDouble(),
      sku: json['sku'],
      url: json['url'],
    );
  }
}
