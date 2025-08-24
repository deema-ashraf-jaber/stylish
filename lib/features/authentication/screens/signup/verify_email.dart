import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stylish/common/widgets/success_screen/success_screen.dart';
import 'package:stylish/features/authentication/screens/login/login.dart';
import 'package:stylish/utils/constants/text_strings.dart';

import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        actions: [
          IconButton(
            color: dark ? Colors.white : Colors.black,
            onPressed: () => Get.offAll(() => LoginScreen()),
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
              // Image
              Image(
                image: dark
                    ? AssetImage(TImages.verifyEmailDark1)
                    : AssetImage(TImages.verifyEmailLight1),
                width: THelperFunctions.screenWidth() * 0.8,
                height: THelperFunctions.screenHeight() * 0.6,
              ),
              SizedBox(height: TSizes.spaceBtwSections),
              // Title & SubTitle
              Text(
                TTexts.confirmEmail,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              Text(
                "support@codingwith.com",
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              Text(
                TTexts.confirmEmailSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: TSizes.spaceBtwSections),

              // Button
              ElevatedButton(
                onPressed: () => Get.to(
                  () => SuccessScreen(
                    image: TImages.verifyEmailDark2,
                    imageDark: TImages.verifyEmailLight2,
                    onPressed: () => Get.to(() => const LoginScreen()),
                    title: TTexts.yourAccountCreatedTitle,
                    subTitle: TTexts.yourAccountCreatedSubTitle,
                  ),
                ),
                child: Text(TTexts.tContinue),
                style: ElevatedButton.styleFrom(
                  foregroundColor: dark ? Colors.black : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(133), // حواف منحنية
                  ),
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 79),
                ),
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              TextButton(onPressed: () {}, child: Text(TTexts.resendEmail)),
            ],
          ),
        ),
      ),
    );
  }
}
