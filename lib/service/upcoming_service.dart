import 'package:codeit/utils/dio_connector.dart';
import 'package:dio/dio.dart';

class UpcomingService {
  static Future<Response> fetchUpcomingClasses() async {
    var response = await DioConnector.dio.get("online-upcoming-classes");
    return response;
  }
}
