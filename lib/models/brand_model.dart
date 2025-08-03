class BrandModel {
  final String brandId;
  final String name;
  final String category;
  final String imageUrl;
  final String background;

  BrandModel({
    required this.brandId,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.background,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) {
    return BrandModel(
      brandId: json['brand_id'],
      name: json['name'],
      category: json['category'],
      imageUrl: json['image_url'],
      background: json['container_background'],
    );
  }
}
