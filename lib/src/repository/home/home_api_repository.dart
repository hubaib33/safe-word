
import 'package:safe_word/core/entities/check_in_management_model.dart';
import 'package:safe_word/core/entities/get_circle_model.dart';

import 'home_repository.dart';

abstract class HomeApiRepository {
  Future<void> createGeoFencing(dynamic body);

  Future<CircleRoles> getGeoFencing();

  Future<CircleRoles> getEmergencyModeDisasters();

  Future<void> createSosAlert(dynamic body);

  Future<CheckInManagementModel> getCheckInMangement(String? fullUrl);

  Future<dynamic> updateCheckInManagement(dynamic body);

  Future<dynamic> deleteCheckInManagement(dynamic body);

  Future<dynamic> autoCheckInUpdate(dynamic body);

  Future<dynamic> updateEditCircleName(dynamic body);

  Future<dynamic> leaveCircle(dynamic body);

  Future<GetCircles> getCircles();


}
