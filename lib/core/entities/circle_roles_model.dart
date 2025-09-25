class CircleRoles {
  List<Data>? data;
  int? statusCode;
  String? message;

  CircleRoles({this.data, this.statusCode, this.message});

  CircleRoles.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    statusCode = json['statusCode'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['statusCode'] = statusCode;
    data['message'] = message;
    return data;
  }
}

class Data {
  int? id;
  String? title;
  String? slug;
  String? createdAt;
  String? updatedAt;

  Data({this.id, this.title, this.slug, this.createdAt, this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    slug = json['slug'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['slug'] = slug;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }

  /// **Empty method to return a default Data instance**
  factory Data.empty() {
    return Data(
      id: null,
      title: "",
      slug: "",
      createdAt: "",
      updatedAt: "",
    );
  }
}
