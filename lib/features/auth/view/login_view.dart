import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/shared/custom_button.dart';
import 'package:hungry_app/shared/custom_text.dart';
import 'package:hungry_app/shared/custom_txtfield.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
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
              CustomTxtfield(hint: 'Enter Your Email'),
              const Gap(20),

              CustomTxtfield(
                hint: 'Enter Your Password',
                icon: CupertinoIcons.eye,
              ),
              const Gap(30),
              CustomButton(),
            ],
          ),
        ),
      ),
    );
  }
}
