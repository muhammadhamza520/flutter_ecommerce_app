class ShopModel {
  bool? success;
  String? message;
  int? count;
  List<Data>? data;

  ShopModel({this.success, this.message, this.count, this.data});

  ShopModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    count = json['count'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    data['count'] = count;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? slug;
  String? contactNumber;
  String? shopName;
  String? shopImage;
  int? approval;
  String? ownerName;

  Data({
    this.slug,
    this.contactNumber,
    this.shopName,
    this.shopImage,
    this.approval,
    this.ownerName,
  });

  Data.fromJson(Map<String, dynamic> json) {
    slug = json['slug'];
    contactNumber = json['contact_number'];
    shopName = json['shop_name'];
    shopImage = json['shop_image'];
    approval = json['approval'];
    ownerName = json['owner_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['slug'] = slug;
    data['contact_number'] = contactNumber;
    data['shop_name'] = shopName;
    data['shop_image'] = shopImage;
    data['approval'] = approval;
    data['owner_name'] = ownerName;
    return data;
  }
}