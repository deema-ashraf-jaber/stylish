import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stylish/features/authentication/screens/onboarding/widgets/onboarding_dot_navigation.dart';
import 'package:stylish/features/authentication/screens/onboarding/widgets/onboarding_next_button.dart';
import 'package:stylish/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:stylish/features/authentication/screens/onboarding/widgets/onboarding_skip.dart';
import 'package:stylish/utils/constants/image_strings.dart';
import 'package:stylish/utils/constants/text_strings.dart';

import '../../../../utils/helpers/helper_functions.dart';
import '../../controllers/onboarding/onboarding_controller.dart';

class onBoardingScreen extends StatelessWidget {
  const onBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());
    final dark = THelperFunctions.isDarkMode(context);
    // TODO: implement build
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              OnBoardingPage(
                image: dark
                    ? TImages.onBoardingImageDark1
                    : TImages.onBoardingImage1,
                title: TTexts.onBrodingTitle1,
                subtitle: TTexts.onBrodingSubTitle1,
              ),
              OnBoardingPage(
                image: dark
                    ? TImages.onBoardingImageDark2
                    : TImages.onBoardingImage2,
                title: TTexts.onBrodingTitle2,
                subtitle: TTexts.onBrodingSubTitle2,
              ),
              OnBoardingPage(
                image: dark
                    ? TImages.onBoardingImageDark3
                    : TImages.onBoardingImage3,
                title: TTexts.onBrodingTitle3,
                subtitle: TTexts.onBrodingSubTitle3,
              ),
            ],
          ),
          const OnBoardingSkip(),

          const onboardingDotNavigation(),
          const OnBoardingNextButton(),
        ],
      ),
    );
  }
}
