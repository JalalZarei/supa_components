import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/components/button_cmp.dart';
import 'package:my_app/pages/home/controller/home_controller.dart';

import '../../../common/app_controller.dart';
import '../../../enums/button_size_enum.dart';
import '../../../enums/button_variant_enum.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Supa Components"),
        actions: [
          IconButton(
            icon: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: AppController.to.toggleTheme,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [_buttons, _textField],
          ),
        ),
      ),
    );
  }

  ButtonCmp get _buttons => ButtonCmp(
    text: "Buttons",
    fillParent: true,
    enabled: true,
    onPressed: () => controller.goToButtons(),
    size: ButtonSize.lg,
    variant: ButtonVariant.primary,
  );

  ButtonCmp get _textField => ButtonCmp(
    text: "TextField",
    fillParent: true,
    enabled: true,
    onPressed: () {},
    size: ButtonSize.lg,
    variant: ButtonVariant.primary,
  );
}
