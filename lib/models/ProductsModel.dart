class ProductsModels {
  int? count;
  String? next;
  String? previous; // Changed from Null to String?
  List<Results>? results;

  ProductsModels({this.count, this.next, this.previous, this.results});

  ProductsModels.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    next = json['next'];
    previous = json['previous'];
    if (json['results'] != null) {
      results = <Results>[];
      json['results'].forEach((v) {
        results!.add(Results.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['count'] = count;
    data['next'] = next;
    data['previous'] = previous;
    if (results != null) {
      data['results'] = results!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Results {
  String? name;
  String? slug;
  List<String>? imageUrls;
  String? priceType;
  String? maxPrice;
  String? minPrice;
  String? minDiscountedPrice;

  Results({
    this.name,
    this.slug,
    this.imageUrls,
    this.priceType,
    this.maxPrice,
    this.minPrice,
    this.minDiscountedPrice,
  });

  Results.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    slug = json['slug'];
    // Safe handling of imageUrls with null check
    if (json['image_urls'] != null) {
      imageUrls = List<String>.from(json['image_urls']);
    }
    priceType = json['price_type'];
    maxPrice = json['max_price'];
    minPrice = json['min_price'];
    minDiscountedPrice = json['min_discounted_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['slug'] = slug;
    data['image_urls'] = imageUrls;
    data['price_type'] = priceType;
    data['max_price'] = maxPrice;
    data['min_price'] = minPrice;
    data['min_discounted_price'] = minDiscountedPrice;
    return data;
  }
}