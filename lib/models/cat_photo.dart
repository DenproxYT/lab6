class CatPhoto {
  final String id;
  final String url;
  final int width;
  final int height;

  const CatPhoto({
    required this.id,
    required this.url,
    required this.width,
    required this.height,
  });

  factory CatPhoto.fromJson(Map<String, dynamic> json) {
    return CatPhoto(
      id: json['id']?.toString() ?? 'unknown',
      url: json['url']?.toString() ?? '',
      width: (json['width'] as num?)?.toInt() ?? 0,
      height: (json['height'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  String toString() {
    return 'CatPhoto{id: $id, url: $url}';
  }
}