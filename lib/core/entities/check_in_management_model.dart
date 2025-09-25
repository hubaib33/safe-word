import 'package:get/get.dart';

class CheckInManagementModel {
  Data? data;
  int? statusCode;
  String? message;

  CheckInManagementModel({this.data, this.statusCode, this.message});

  CheckInManagementModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    statusCode = json['statusCode'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['statusCode'] = statusCode;
    data['message'] = message;
    return data;
  }
}

class Data {
  List<Results>? results;
  int? total;
  Null page;
  Meta? meta;
  Links? links;

  Data({this.results, this.total, this.page, this.meta, this.links});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['results'] != null) {
      results = <Results>[];
      json['results'].forEach((v) {
        results!.add(Results.fromJson(v));
      });
    }
    total = json['total'];
    page = json['page'];
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
    links = json['links'] != null ? Links.fromJson(json['links']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (results != null) {
      data['results'] = results!.map((v) => v.toJson()).toList();
    }
    data['total'] = total;
    data['page'] = page;
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    if (links != null) {
      data['links'] = links!.toJson();
    }
    return data;
  }
}

class Results {
  int? id;
  String? name;
  int? userId;
  int? geofencingId;
  String? location;
  String? lat;
  String? long;
  int? radius;
  String? alertType;
  RxBool? autoCheckInRx;
  String? createdAt;
  String? updatedAt;
  Geofencing? geofencing;

  Results(
      {this.id,
      this.name,
      this.userId,
      this.geofencingId,
      this.location,
      this.lat,
      this.long,
      this.radius,
      this.alertType,
      this.autoCheckInRx,
      this.createdAt,
      this.updatedAt,
      this.geofencing});

  Results.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    userId = json['user_id'];
    geofencingId = json['geofencing_id'];
    location = json['location'];
    lat = json['lat'];
    long = json['long'];
    radius = json['radius'];
    alertType = json['alert_type'];
    autoCheckInRx = json['auto_check_in'] == 0 ? false.obs : true.obs;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    geofencing = json['geofencing'] != null
        ? Geofencing.fromJson(json['geofencing'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['user_id'] = userId;
    data['geofencing_id'] = geofencingId;
    data['location'] = location;
    data['lat'] = lat;
    data['long'] = long;
    data['radius'] = radius;
    data['alert_type'] = alertType;
    data['auto_check_in'] = autoCheckInRx;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (geofencing != null) {
      data['geofencing'] = geofencing!.toJson();
    }
    return data;
  }

  // 🔹 Toggle function inside model
  void toggleAutoCheckIn() {
    autoCheckInRx!.value = !autoCheckInRx!.value;
  }
}

class Geofencing {
  int? id;
  String? title;
  String? slug;
  String? createdAt;
  String? updatedAt;

  Geofencing({this.id, this.title, this.slug, this.createdAt, this.updatedAt});

  Geofencing.fromJson(Map<String, dynamic> json) {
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
}

class Meta {
  int? totalItems;
  int? itemsPerPage;
  int? totalPages;
  int? currentPage;

  Meta({this.totalItems, this.itemsPerPage, this.totalPages, this.currentPage});

  Meta.fromJson(Map<String, dynamic> json) {
    totalItems = json['totalItems'];
    itemsPerPage = json['itemsPerPage'];
    totalPages = json['totalPages'];
    currentPage = json['currentPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['totalItems'] = totalItems;
    data['itemsPerPage'] = itemsPerPage;
    data['totalPages'] = totalPages;
    data['currentPage'] = currentPage;
    return data;
  }
}

class Links {
  String? first;
  dynamic previous;
  dynamic next;
  String? last;

  Links({this.first, this.previous, this.next, this.last});

  Links.fromJson(Map<String, dynamic> json) {
    first = json['first'];
    previous = json['previous'];
    next = json['next'];
    last = json['last'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['first'] = first;
    data['previous'] = previous;
    data['next'] = next;
    data['last'] = last;
    return data;
  }
}
