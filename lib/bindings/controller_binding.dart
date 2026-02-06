import 'package:codeit/controller/upcoming_controller.dart';
import 'package:get/get.dart';

class ControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<UpcomingController>(UpcomingController(), permanent: true);
  }
}
