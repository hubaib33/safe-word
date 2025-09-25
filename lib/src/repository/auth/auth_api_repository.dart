import 'package:safe_word/core/entities/circle_model.dart';
import 'package:safe_word/core/entities/circle_roles_model.dart';

import 'auth_repository.dart';

abstract class AuthApiRepository {
  Future<UserModel> signUp({required Map<String, dynamic> fields, File? file});

  Future<UserModel> loginApi(dynamic body);

  Future<void> verifyOtp(dynamic body);

  Future<UserDetail> getProfileDetails();

  Future<UserDetail> updateUserProfileData(
      {required Map<String, dynamic> fields, File? file});

  Future<void> createCircle(dynamic body);

  Future<CircleRoles> getCirclesRoles();

  Future<CircleModel> getCircles();

}
