import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stylish/common/styles/spacing_styles.dart';
import 'package:stylish/features/authentication/screens/login/widgets/login_form.dart';
import 'package:stylish/features/authentication/screens/signup/signup.dart';
import 'package:stylish/utils/constants/colors.dart';

import '../../../../common/widgets/login_signup/form_divider.dart';
import '../../../../common/widgets/login_signup/header_login_signup.dart';
import '../../../../common/widgets/login_signup/social_buttons.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? Color(0xff121212) : TColors.backgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyles.paddingWithAppBarHeight,
          child: Column(
            children: [
              // logo , title
              THeaders(titleText: TTexts.loginTitle, image: TImages.logo),
              // form
              TLoginForm(),

              //Divider
              TFormDivider(dividerText: TTexts.or),

              const SizedBox(height: TSizes.spaceBtwSections),

              //footer
              TSocialButtons(
                text: TTexts.dont_have,
                textButton: TTexts.signupTitle,
                onTap: () => Get.to(() => const SignupScreen()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
