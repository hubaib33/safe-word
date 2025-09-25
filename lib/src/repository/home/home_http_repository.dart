import 'package:safe_word/core/data/network/base_api_services.dart';
import 'package:safe_word/core/data/network/network_api_services.dart';
import 'package:safe_word/core/entities/check_in_management_model.dart';
import 'package:safe_word/core/entities/circle_roles_model.dart';
import 'package:safe_word/core/entities/get_circle_model.dart';
import 'package:safe_word/src/repository/home/home_api_repository.dart';

class HomeHttpRepository extends HomeApiRepository {
  final BaseApiServices baseApiServices = NetworkApiServices();

  @override
  Future<void> createGeoFencing(dynamic body) async {
    try {
      return await baseApiServices.getPostApiResponse(
          "geofencing/create", body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CircleRoles> getGeoFencing() async {
    try {
      final response =
          await baseApiServices.getGetApiResponse("geofencing/dropdown");
      return CircleRoles.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CircleRoles> getEmergencyModeDisasters() async {
    try {
      final response =
          await baseApiServices.getGetApiResponse("crisis/dropdown");
      return CircleRoles.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> createSosAlert(dynamic body) async {
    try {
      return await baseApiServices.getPostApiResponse("sos-alert/create", body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CheckInManagementModel> getCheckInMangement(String? fullUrl) async {
    try {
      final response = await baseApiServices.getPostApiResponse(
          "geofencing/paginated", null, {}, fullUrl);
      return CheckInManagementModel.fromJson(
        response,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<dynamic> deleteCheckInManagement(dynamic body) async {
    try {
      return await baseApiServices.getPostApiResponse(
          "geofencing/delete", body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<dynamic> updateCheckInManagement(dynamic body) async {
    try {
      return await baseApiServices.getPostApiResponse(
          "geofencing/update", body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<dynamic> autoCheckInUpdate(dynamic body) async {
    try {
      return await baseApiServices.getPostApiResponse(
          "geofencing/auto-check-in", body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future updateEditCircleName(dynamic body) async {
    try {
      return await baseApiServices.getPostApiResponse("circle/update", body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future leaveCircle(dynamic body) async {
    try {
      return await baseApiServices.getPostApiResponse(
          "circle/leave-circle", body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<GetCircles> getCircles() async {
    try {
      final data =
          await baseApiServices.getPostApiResponse("circle/paginated", null);

      return GetCircles.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }
}
