import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/device/device_utility.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../controllers/onboarding/onboarding_controller.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: TDeviceUtils.getBottomNavigationBarHeight() + 20,
      left: TSizes.defaultSpace + 600,
      // right: TSizes.defaultSpace,
      // bottom: TDeviceUtils.getBottomNavigationBarHeight(),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(133),
          ),
          padding: EdgeInsets.symmetric(horizontal: 43, vertical: 19),
          foregroundColor: dark ? Colors.black : Colors.white,
        ),
        onPressed: () => OnBoardingController.instance.nextPage(),
        child: Row(
          children: [
            Text(
              "Next",
              style: TextStyle(color: dark ? Colors.white : Colors.black),
            ),
            Icon(
              Iconsax.arrow_right_3,
              color: dark ? Colors.white : Colors.black,
            ),
            // Icon(Iconsax.arrow_right_3),
            // Icon(Iconsax.arrow_right_3),
          ],
        ),
      ),
    );
  }
}
