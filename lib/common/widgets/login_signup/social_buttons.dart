import 'package:flutter/material.dart';

import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';

class TSocialButtons extends StatelessWidget {
  const TSocialButtons({
    super.key,
    required this.textButton,
    required this.text,
    required this.onTap,
  });
  final String textButton;
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 77.5,
              height: 77.5,
              decoration: BoxDecoration(
                color: dark ? Color(0xFF2c2c2c) : Colors.white,
                border: dark
                    ? Border.all(color: Color(0xFF2c2c2c))
                    : Border.all(color: Colors.white),
                borderRadius: BorderRadius.circular(100),
              ),
              child: IconButton(
                onPressed: () {},
                icon: const Image(
                  image: AssetImage(TImages.facebook),
                  width: TSizes.iconLg,
                  height: TSizes.iconLg,
                ),
              ),
            ),
            const SizedBox(width: TSizes.spaceBtwItems + 18),
            Container(
              width: 77.5,
              height: 77.5,
              decoration: BoxDecoration(
                color: dark ? Color(0xFF2c2c2c) : Colors.white,
                border: dark
                    ? Border.all(color: Color(0xFF2c2c2c))
                    : Border.all(color: Colors.white),
                borderRadius: BorderRadius.circular(100),
              ),
              child: IconButton(
                onPressed: () {},
                icon: const Image(
                  image: AssetImage(TImages.google),
                  width: TSizes.iconLg,
                  height: TSizes.iconLg,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: TSizes.spaceBtwItems),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(text, style: Theme.of(context).textTheme.bodyMedium),
            TextButton(
              onPressed: onTap,
              child: Text(
                textButton,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
