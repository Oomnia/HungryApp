import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/features/auth/widgets/custom_button.dart';
import 'package:hungry_app/shared/custom_text.dart';
import 'package:hungry_app/shared/custom_txtfield.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController passController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColor.primary,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const Gap(140),
                    SvgPicture.asset('assets/logo/logo.svg'),
                    const Gap(20),
                    CustomText(
                      text: 'Welcome Back, Discover The Fast Food',
                      color: Colors.white70,
                      size: 13,
                      fweight: FontWeight.w500,
                    ),
                    const Gap(50),
                    CustomTxtfield(
                      hint: 'Your Email',
                      isPassword: false,
                      controller: emailController,
                    ),
                    const Gap(20),

                    CustomTxtfield(
                      hint: 'Your Password',
                      icon: CupertinoIcons.eye,
                      isPassword: true,
                      controller: passController,
                    ),
                    const Gap(30),
                    CustomButton(
                      text: 'Login',
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          print('Sucess');
                        }
                      },
                    ),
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
