class GetCircles {
  Data? data;
  int? statusCode;
  String? message;

  GetCircles({this.data, this.statusCode, this.message});

  GetCircles.fromJson(Map<String, dynamic> json) {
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
  int? roleCircleId;
  Null inviteCode;
  String? createdAt;
  String? updatedAt;
  List<Members>? members;
  Member? member;

  Results(
      {this.id,
      this.name,
      this.userId,
      this.roleCircleId,
      this.inviteCode,
      this.createdAt,
      this.updatedAt,
      this.members,
      this.member});

  Results.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    userId = json['user_id'];
    roleCircleId = json['role_circle_id'];
    inviteCode = json['invite_code'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['members'] != null) {
      members = <Members>[];
      json['members'].forEach((v) {
        members!.add(Members.fromJson(v));
      });
    }
    member = json['member'] != null ? Member.fromJson(json['member']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['user_id'] = userId;
    data['role_circle_id'] = roleCircleId;
    data['invite_code'] = inviteCode;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (members != null) {
      data['members'] = members!.map((v) => v.toJson()).toList();
    }
    if (member != null) {
      data['member'] = member!.toJson();
    }
    return data;
  }
}

class Members {
  int? id;
  int? circleId;
  int? invitedBy;
  int? userId;
  String? status;
  String? role;
  String? createdAt;
  String? updatedAt;
  User? user;

  Members(
      {this.id,
      this.circleId,
      this.invitedBy,
      this.userId,
      this.status,
      this.role,
      this.createdAt,
      this.updatedAt,
      this.user});

  Members.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    circleId = json['circle_id'];
    invitedBy = json['invited_by'];
    userId = json['user_id'];
    status = json['status'];
    role = json['role'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['circle_id'] = circleId;
    data['invited_by'] = invitedBy;
    data['user_id'] = userId;
    data['status'] = status;
    data['role'] = role;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  Null profileImage;
  String? email;
  String? phoneNumber;
  String? fullName;
  String? platform;
  String? role;
  Null platformToken;
  String? lat;
  String? long;
  int? isVerified;
  int? isDeleted;
  String? createdAt;
  String? updatedAt;

  User(
      {this.id,
      this.profileImage,
      this.email,
      this.phoneNumber,
      this.fullName,
      this.platform,
      this.role,
      this.platformToken,
      this.lat,
      this.long,
      this.isVerified,
      this.isDeleted,
      this.createdAt,
      this.updatedAt});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    profileImage = json['profile_image'];
    email = json['email'];
    phoneNumber = json['phone_number'];
    fullName = json['full_name'];
    platform = json['platform'];
    role = json['role'];
    platformToken = json['platform_token'];
    lat = json['lat'];
    long = json['long'];
    isVerified = json['is_verified'];
    isDeleted = json['is_deleted'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['profile_image'] = profileImage;
    data['email'] = email;
    data['phone_number'] = phoneNumber;
    data['full_name'] = fullName;
    data['platform'] = platform;
    data['role'] = role;
    data['platform_token'] = platformToken;
    data['lat'] = lat;
    data['long'] = long;
    data['is_verified'] = isVerified;
    data['is_deleted'] = isDeleted;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Member {
  int? id;
  int? circleId;
  int? invitedBy;
  int? userId;
  String? status;
  String? role;
  String? createdAt;
  String? updatedAt;

  Member(
      {this.id,
      this.circleId,
      this.invitedBy,
      this.userId,
      this.status,
      this.role,
      this.createdAt,
      this.updatedAt});

  Member.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    circleId = json['circle_id'];
    invitedBy = json['invited_by'];
    userId = json['user_id'];
    status = json['status'];
    role = json['role'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['circle_id'] = circleId;
    data['invited_by'] = invitedBy;
    data['user_id'] = userId;
    data['status'] = status;
    data['role'] = role;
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
  Null previous;
  Null next;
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
