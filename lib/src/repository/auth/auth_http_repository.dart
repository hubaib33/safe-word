import 'package:safe_word/core/entities/circle_model.dart';
import 'package:safe_word/core/entities/circle_roles_model.dart';

import 'auth_repository.dart';

class AuthHttpRepository extends AuthApiRepository {
  final BaseApiServices baseApiServices = NetworkApiServices();

  @override
  Future<UserModel> signUp(
      {required Map<String, dynamic> fields, File? file}) async {
    try {
      final response = await baseApiServices.getPostFormApiResponse(
          url: "auth/sign-up", fields: fields, file: file);
      return UserModel.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }
  
  @override
  Future<UserModel> loginApi(dynamic body) async {
    try {
      final response =
          await baseApiServices.getPostApiResponse("auth/login", body);
      return UserModel.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> verifyOtp(dynamic body) async {
    try {
      return await baseApiServices.getPostApiResponse("auth/otp-verify", body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserDetail> getProfileDetails() async {
    try {
      final response =
          await baseApiServices.getGetApiResponse("users/current-user");
      return UserDetail.fromJson(response["data"]);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserDetail> updateUserProfileData(
      {required Map<String, dynamic> fields, File? file}) async {
    try {
      final response = await baseApiServices.getPostFormApiResponse(
          url: "users/update", fields: fields, file: file);
      return UserDetail.fromJson(response["data"]);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> createCircle(body) async {
    try {
      await baseApiServices.getPostApiResponse("circle/create", body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CircleRoles> getCirclesRoles() async {
    try {
      final response =
          await baseApiServices.getGetApiResponse("circle-roles/dropdown");

      return CircleRoles.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CircleModel> getCircles() async {
    try {
      final response =
          await baseApiServices.getGetApiResponse("circle/dropdown");
      return CircleModel.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }
}
