class BannerModel {
  final String id;
  final String title;
  final String url;

  BannerModel({
    required this.id,
    required this.title,
    required this.url,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id'],
      title: json['title'],
      url: json['url'],
    );
  }
}
