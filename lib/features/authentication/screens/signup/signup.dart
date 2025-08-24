import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stylish/common/widgets/login_signup/social_buttons.dart';
import 'package:stylish/features/authentication/screens/login/login.dart';
import 'package:stylish/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:stylish/utils/constants/image_strings.dart';
import 'package:stylish/utils/constants/sizes.dart';

import '../../../../common/widgets/login_signup/form_divider.dart';
import '../../../../common/widgets/login_signup/header_login_signup.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return Scaffold(
      backgroundColor: dark ? Color(0xff121212) : TColors.backgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// logo + title
              THeaders(titleText: TTexts.signupTitle, image: TImages.logo),
              const SizedBox(height: TSizes.spaceBtwSections),
              // form
              const TSignupForm(),
              const SizedBox(height: TSizes.spaceBtwSections),

              //Divider
              const TFormDivider(dividerText: TTexts.or),

              const SizedBox(height: TSizes.spaceBtwSections),

              //footer
              TSocialButtons(
                text: TTexts.isHaveAccount,
                textButton: TTexts.loginTitle,
                onTap: () => Get.to(() => const LoginScreen()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
