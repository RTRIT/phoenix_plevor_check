import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/ui/component/component_text.dart';

import 'login_controller.dart';

class LoginScreen extends GetWidget<LoginController> {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: GestureDetector(
            child: const Text('Login'),
            onDoubleTap: () {
              controller.onAddDefaultCredentials();
            },
          ),
          titleSpacing: 0,
          leadingWidth: 16.w,
          leading: Container(),
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Form(
              key: controller.formKey,
              child: AutofillGroup(
                child: Column(
                  children: [
                    ComponentSpace(64.h),
                    ComponentTextView(
                      text: 'Welcome to PLEVO CHECK',
                      style: TextStyle(
                        fontSize: Theme.of(context).textTheme.titleLarge?.fontSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ).animate().fadeIn().slideX(duration: 500.ms, curve: Curves.easeInQuart),
                    ComponentSpace(24.h),
                    Row(
                      children: [
                        Expanded(
                          child: ComponentInput(
                            controller: controller.serverNameController,
                            hint: 'Server name',
                            label: 'Server name',
                          ),
                        ),
                        ComponentTextView(
                          text: '.plevoserver.de',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),
                    ComponentSpace(18.h),
                    ComponentInput(
                      controller: controller.userNameController,
                      hint: 'Username',
                      autofillHints: const [AutofillHints.username],
                      label: 'Username',
                    ),
                    ComponentSpace(18.h),
                    ComponentInput(
                      controller: controller.passwordController,
                      hint: 'Password',
                      label: 'Password',
                      autofillHints: const [AutofillHints.password],
                      obscureText: true,
                    ),
                    ComponentSpace(18.h),
                    ComponentButton(
                      text: 'LOGIN',
                      isFullWidth: true,
                      onTap: () {
                        controller.login();
                      },
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
