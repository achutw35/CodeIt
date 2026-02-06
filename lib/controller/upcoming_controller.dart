import 'package:codeit/model/upcoming_model.dart';
import 'package:codeit/service/upcoming_service.dart';
import 'package:get/get.dart';

class UpcomingController extends GetxController {
  var upcoming = UpcomingClassModel(total: 0, upcomingClasses: []).obs;
  var isLoading = false.obs;

  Future getUpcomingClasses() async {
    try {
      isLoading(true);
      var response = await UpcomingService.fetchUpcomingClasses();
      if (response.statusCode == 200) {
        upcoming.value = UpcomingClassModel.fromJson(response.data);
      }
    } finally {
      isLoading(false);
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getUpcomingClasses();
  }
}
