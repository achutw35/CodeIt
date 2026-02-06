import 'package:codeit/controller/upcoming_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var controller = Get.find<UpcomingController>();
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Home"),
        ),
        body: Obx(() {
          if (controller.isLoading.value == true) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else {
            return SingleChildScrollView(
              child: Column(
                children: [
                  //w1
                  ListView.builder(
                    itemCount: controller.upcoming.value.upcomingClasses.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (BuildContext context, int index) {
                      var course =
                          controller.upcoming.value.upcomingClasses[index];
                      return ListTile(
                        leading: Image.network("${course.image}"),
                        title: Text("${course.courseName}",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        subtitle: Text("${course.date}"),
                        trailing: Text("${course.price}"),
                      );
                    },
                  )
                  //w2
                  //w3
                ],
              ),
            );
          }
        }),
      ),
    );
  }
}
