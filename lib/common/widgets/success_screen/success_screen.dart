import 'package:flutter/material.dart';
import 'package:stylish/common/styles/spacing_styles.dart';

import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/helper_functions.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({
    super.key,
    required this.image,
    required this.imageDark,
    required this.title,
    required this.subTitle,
    required this.onPressed,
  });
  final String image, imageDark, title, subTitle;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyles.paddingWithAppBarHeight * 2,
          child: Column(
            children: [
              Image(
                image: dark ? AssetImage(image) : AssetImage(imageDark),
                width: THelperFunctions.screenWidth() * 0.8,
                height: THelperFunctions.screenHeight() * 0.6,
              ),
              SizedBox(height: TSizes.spaceBtwSections),
              // Title & SubTitle
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              Text(
                subTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: TSizes.spaceBtwSections),
              // Button
              ElevatedButton(
                onPressed: onPressed,
                child: Text(TTexts.tContinue),
                style: ElevatedButton.styleFrom(
                  foregroundColor: dark ? Colors.black : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(133), // حواف منحنية
                  ),
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 79),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
