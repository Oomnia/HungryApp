import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/features/auth/widgets/custom_button.dart';
import 'package:hungry_app/shared/custom_txtfield.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController passController = TextEditingController();
    TextEditingController confirmPassController = TextEditingController();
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
                    //const Gap(80),
                    SvgPicture.asset('assets/logo/logo.svg'),
                    const Gap(50),
                    CustomTxtfield(
                      hint: 'Name',
                      isPassword: false,
                      controller: nameController,
                    ),
                    const Gap(20),
                    CustomTxtfield(
                      hint: 'Email Address',
                      isPassword: false,
                      controller: emailController,
                    ),
                    const Gap(20),
                    CustomTxtfield(
                      hint: 'Password',
                      icon: CupertinoIcons.eye,
                      isPassword: true,
                      controller: passController,
                    ),
                    const Gap(20),
                    CustomTxtfield(
                      hint: 'Confirm Password',
                      icon: CupertinoIcons.eye,
                      isPassword: true,
                      controller: confirmPassController,
                    ),
                    const Gap(40),
                    CustomButton(
                      text: 'Sign Up',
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
