import 'package:flutter/material.dart';

import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';

class TProductsContainer extends StatelessWidget {
  const TProductsContainer({
    super.key,
    required this.colorContainer,
    required this.textImage,
    required this.nameProduct,
    required this.price,
    required this.onTap,
  });
  final Color colorContainer;
  final String textImage, nameProduct, price;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 7),
        child: Container(
          padding: EdgeInsets.only(top: 5, right: 6, left: 6),
          width: 154,
          height: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: dark ? Colors.black : Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 142,
                height: 133,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: colorContainer,
                ),
                child: Image(image: AssetImage(textImage)),
              ),
              const SizedBox(height: TSizes.spaceBtwItems - 6),
              Text(
                nameProduct,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.apply(fontWeightDelta: 1),
              ),
              Text(
                price,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.apply(fontWeightDelta: 1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
