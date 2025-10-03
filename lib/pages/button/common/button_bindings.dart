import 'package:get/get.dart';
import 'package:my_app/pages/button/controller/button_controller.dart';

class ButtonBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ButtonController());
  }
}
