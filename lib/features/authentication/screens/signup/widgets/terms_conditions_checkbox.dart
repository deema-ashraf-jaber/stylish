import 'package:flutter/material.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class TTermsAndConditionsCheckBox extends StatelessWidget {
  const TTermsAndConditionsCheckBox({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(value: true, onChanged: (value) {}),
        ),
        const SizedBox(width: TSizes.spaceBtwItems - 11),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: TTexts.isAccept,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              TextSpan(
                text: TTexts.terms_conditions,
                style: Theme.of(context).textTheme.bodyMedium!.apply(
                  // fontWeightDelta: 5,
                  color: dark ? Colors.white : Colors.black,
                  decorationColor: dark ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
