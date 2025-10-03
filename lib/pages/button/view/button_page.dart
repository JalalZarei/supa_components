import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/pages/button/controller/button_controller.dart';

class ButtonPage extends GetView<ButtonController> {
  const ButtonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Buttons Component Page")));
  }
}
