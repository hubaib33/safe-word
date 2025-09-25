class UserModel {
  Data? data;
  int? statusCode;
  String? message;

  UserModel({this.data, this.statusCode, this.message});

  UserModel.fromJson(Map<String, dynamic> json) {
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

  @override
  String toString() {
    return 'UserModel(statusCode: $statusCode, message: $message, data: $data)';
  }
}

class Data {
  String? token;
  UserDetail? userDetail;

  Data({this.token, this.userDetail});

  Data.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    userDetail = json['user_detail'] != null
        ? UserDetail.fromJson(json['user_detail'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['token'] = token;
    if (userDetail != null) {
      data['user_detail'] = userDetail!.toJson();
    }
    return data;
  }

  @override
  String toString() {
    return 'Data(token: $token, userDetail: $userDetail)';
  }
}

class UserDetail {
  String? lat;
  String? long;
  int? id;
  dynamic profileImage;
  String? email;
  String? phoneNumber;
  String? fullName;
  String? platform;
  String? role;
  dynamic platformToken;
  int? isVerified;
  int? isDeleted;
  String? createdAt;
  String? updatedAt;

  UserDetail(
      {this.lat,
      this.long,
      this.id,
      this.profileImage,
      this.email,
      this.phoneNumber,
      this.fullName,
      this.platform,
      this.role,
      this.platformToken,
      this.isVerified,
      this.isDeleted,
      this.createdAt,
      this.updatedAt});

  UserDetail.fromJson(Map<String, dynamic> json) {
    lat = json['lat'];
    long = json['long'];
    id = json['id'];
    profileImage = json['profile_image'];
    email = json['email'];
    phoneNumber = json['phone_number'];
    fullName = json['full_name'];
    platform = json['platform'];
    role = json['role'];
    platformToken = json['platform_token'];
    isVerified = json['is_verified'];
    isDeleted = json['is_deleted'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lat'] = lat;
    data['long'] = long;
    data['id'] = id;
    data['profile_image'] = profileImage;
    data['email'] = email;
    data['phone_number'] = phoneNumber;
    data['full_name'] = fullName;
    data['platform'] = platform;
    data['role'] = role;
    data['platform_token'] = platformToken;
    data['is_verified'] = isVerified;
    data['is_deleted'] = isDeleted;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }

  @override
  String toString() {
    return 'UserDetail(id: $id, fullName: $fullName, email: $email, phoneNumber: $phoneNumber, '
        'lat: $lat, long: $long, platform: $platform, role: $role, isVerified: $isVerified, '
        'isDeleted: $isDeleted, createdAt: $createdAt, updatedAt: $updatedAt, '
        'profileImage: $profileImage, platformToken: $platformToken)';
  }
}
