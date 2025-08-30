import 'package:flutter/material.dart';

import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';

class TVerticalImageText extends StatelessWidget {
  const TVerticalImageText({
    super.key,
    required this.image,
    required this.title,
    // required this.textColor,
    required this.backgroudColorLight,
    this.onTap,
    required this.backgroudColorDark,
  });

  final String image, title;
  // final Color textColor;
  final Color backgroudColorLight;
  final Color backgroudColorDark;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Padding(
      padding: const EdgeInsets.only(right: TSizes.spaceBtwItems + 1),
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: 71,
          height: 75,
          decoration: BoxDecoration(
            color: dark ? backgroudColorDark : backgroudColorLight,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 9),
                  child: Image(fit: BoxFit.cover, image: AssetImage(image)),
                ),
                SizedBox(height: TSizes.sm),
                Text(title, style: Theme.of(context).textTheme.labelMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
