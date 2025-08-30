import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stylish/features/authentication/screens/login/login.dart';
import 'package:stylish/utils/constants/image_strings.dart';
import 'package:stylish/utils/constants/sizes.dart';
import 'package:stylish/utils/constants/text_strings.dart';

import '../../../../utils/helpers/helper_functions.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            color: dark ? Colors.white : Colors.black,
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Image with 60% of screen width
              Image(
                image: dark
                    ? AssetImage(TImages.verifyEmailDark1)
                    : AssetImage(TImages.verifyEmailLight1),
                width: THelperFunctions.screenWidth() * 0.8,
                height: THelperFunctions.screenHeight() * 0.6,
              ),
              SizedBox(height: TSizes.spaceBtwItems),
              // Title & SubTitle
              Text(
                TTexts.changeYourPasswordTitle,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              Text(
                TTexts.changeYourPasswordSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: TSizes.spaceBtwSections),
              // Button
              ElevatedButton(
                onPressed: () => Get.off(() => const LoginScreen()),
                style: ElevatedButton.styleFrom(
                  foregroundColor: dark ? Colors.black : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(133), // حواف منحنية
                  ),
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 79),
                ),
                child: Text(TTexts.done),
              ),
              SizedBox(height: TSizes.spaceBtwItems),
              TextButton(onPressed: () {}, child: Text(TTexts.resendEmail)),
            ],
          ),
        ),
      ),
    );
  }
}
