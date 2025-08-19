class ProductDetails {
  bool? success;
  String? message;
  Data? data;

  ProductDetails({this.success, this.message, this.data});

  ProductDetails.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<Attributes>? attributes;
  List<ProductVariants>? productVariants;
  List<ProductSpecifications>? productSpecifications;

  Data({this.attributes, this.productVariants, this.productSpecifications});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['attributes'] != null) {
      attributes = <Attributes>[];
      json['attributes'].forEach((v) {
        attributes!.add(Attributes.fromJson(v));
      });
    }
    if (json['product_variants'] != null) {
      productVariants = <ProductVariants>[];
      json['product_variants'].forEach((v) {
        productVariants!.add(ProductVariants.fromJson(v));
      });
    }
    if (json['product_specifications'] != null) {
      productSpecifications = <ProductSpecifications>[];
      json['product_specifications'].forEach((v) {
        productSpecifications!.add(ProductSpecifications.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (attributes != null) {
      data['attributes'] = attributes!.map((v) => v.toJson()).toList();
    }
    if (productVariants != null) {
      data['product_variants'] = productVariants!.map((v) => v.toJson()).toList();
    }
    if (productSpecifications != null) {
      data['product_specifications'] = productSpecifications!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Attributes {
  String? attributeSlug;
  String? attributeName;
  List<AttributeValues>? attributeValues;

  Attributes({this.attributeSlug, this.attributeName, this.attributeValues});

  Attributes.fromJson(Map<String, dynamic> json) {
    attributeSlug = json['attribute_slug'];
    attributeName = json['attribute_name'];
    if (json['attribute_values'] != null) {
      attributeValues = <AttributeValues>[];
      json['attribute_values'].forEach((v) {
        attributeValues!.add(AttributeValues.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['attribute_slug'] = attributeSlug;
    data['attribute_name'] = attributeName;
    if (attributeValues != null) {
      data['attribute_values'] = attributeValues!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AttributeValues {
  String? value;
  int? key;

  AttributeValues({this.value, this.key});

  AttributeValues.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    key = json['key'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['value'] = value;
    data['key'] = key;
    return data;
  }
}

class ProductVariants {
  String? sku;
  int? variantId;
  String? productName;
  int? approved;
  dynamic minPrice;
  dynamic maxPrice;
  String? productDescription;
  String? brandName;
  String? brandSlug;
  String? categorySlug;
  int? categoryId;
  String? categoryName;
  List<int>? attributeValues;
  List<String>? productImages;
  String? colorImage;

  ProductVariants({
    this.sku,
    this.variantId,
    this.productName,
    this.approved,
    this.minPrice,
    this.maxPrice,
    this.productDescription,
    this.brandName,
    this.brandSlug,
    this.categorySlug,
    this.categoryId,
    this.categoryName,
    this.attributeValues,
    this.productImages,
    this.colorImage,
  });

  ProductVariants.fromJson(Map<String, dynamic> json) {
    sku = json['sku'];
    variantId = json['variant_id'];
    productName = json['product_name'];
    approved = json['approved'];
    minPrice = json['min_price'];
    maxPrice = json['max_price'];
    productDescription = json['product_description'];
    brandName = json['brand_name'];
    brandSlug = json['brand_slug'];
    categorySlug = json['category_slug'];
    categoryId = json['category_id'];
    categoryName = json['category_name'];

    // Safe handling of attributeValues with null check
    if (json['attribute_values'] != null) {
      attributeValues = List<int>.from(json['attribute_values']);
    }

    // Safe handling of productImages with null check
    if (json['product_images'] != null) {
      productImages = List<String>.from(json['product_images']);
    }

    colorImage = json['color_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sku'] = sku;
    data['variant_id'] = variantId;
    data['product_name'] = productName;
    data['approved'] = approved;
    data['min_price'] = minPrice;
    data['max_price'] = maxPrice;
    data['product_description'] = productDescription;
    data['brand_name'] = brandName;
    data['brand_slug'] = brandSlug;
    data['category_slug'] = categorySlug;
    data['category_id'] = categoryId;
    data['category_name'] = categoryName;
    data['attribute_values'] = attributeValues;
    data['product_images'] = productImages;
    data['color_image'] = colorImage;
    return data;
  }
}

class ProductSpecifications {
  int? id;
  String? specificationName;
  String? specificationValue;

  ProductSpecifications({this.id, this.specificationName, this.specificationValue});

  ProductSpecifications.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    specificationName = json['specification_name'];
    specificationValue = json['specification_value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['specification_name'] = specificationName;
    data['specification_value'] = specificationValue;
    return data;
  }
}