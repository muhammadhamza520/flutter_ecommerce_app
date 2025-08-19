class BrandModel {
  final int? count;
  final String? next;
  final String? previous;
  final List<Brand> results;

  const BrandModel({
    this.count,
    this.next,
    this.previous,
    this.results = const [],
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) {
    return BrandModel(
      count: json['count'] as int?,
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>?)
          ?.map((v) => Brand.fromJson(v as Map<String, dynamic>))
          .toList() ??
          const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'count': count,
      'next': next,
      'previous': previous,
      'results': results.map((v) => v.toJson()).toList(),
    };
  }

  // Helper methods
  bool get hasNext => next != null && next!.isNotEmpty;
  bool get hasPrevious => previous != null && previous!.isNotEmpty;
  bool get isEmpty => results.isEmpty;
  int get resultCount => results.length;

  @override
  String toString() {
    return 'BrandModel(count: $count, next: $next, previous: $previous, results: ${results.length} items)';
  }
}

class Brand {
  final String? name;
  final String? slug;
  final String? imageUrl;

  const Brand({
    this.name,
    this.slug,
    this.imageUrl,
  });

  factory Brand.fromJson(Map<String, dynamic> json) {
    return Brand(
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      imageUrl: json['image_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'slug': slug,
      'image_url': imageUrl,
    };
  }

  // Helper methods
  bool get hasValidImage => imageUrl != null && imageUrl!.isNotEmpty;
  String get displayName => name ?? 'Unknown Brand';

  @override
  String toString() {
    return 'Brand(name: $name, slug: $slug, imageUrl: $imageUrl)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Brand &&
        other.name == name &&
        other.slug == slug &&
        other.imageUrl == imageUrl;
  }

  @override
  int get hashCode => name.hashCode ^ slug.hashCode ^ imageUrl.hashCode;
}

// Optional: Extension for additional functionality
extension BrandModelExtensions on BrandModel {
  List<Brand> get brandsWithImages =>
      results.where((brand) => brand.hasValidImage).toList();

  Brand? findBySlug(String slug) =>
      results.where((brand) => brand.slug == slug).firstOrNull;

  List<Brand> searchByName(String query) =>
      results.where((brand) =>
      brand.name?.toLowerCase().contains(query.toLowerCase()) ?? false
      ).toList();
}