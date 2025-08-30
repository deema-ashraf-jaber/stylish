import 'package:flutter/material.dart';
import 'package:stylish/common/widgets/custom_shapes/containers/container_categories.dart';
import 'package:stylish/common/widgets/texts/section_heading.dart';
import 'package:stylish/features/shope/screens/home/widgets/home_appbar.dart';
import 'package:stylish/features/shope/screens/home/widgets/home_categories.dart';
import 'package:stylish/utils/constants/image_strings.dart';
import 'package:stylish/utils/constants/sizes.dart';

import '../../../../common/widgets/custom_shapes/containers/container_product.dart';
import '../../../../common/widgets/custom_shapes/containers/search_countainer.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? Color(0xffFBFBFD) : TColors.backgroundColor,
      appBar: THomeAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    TTexts.homeAppbarTitle,
                    style: TextStyle(
                      fontSize: TSizes.xl,
                      color: dark ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  Text(
                    TTexts.homeAppbarSubTitle,
                    style: TextStyle(
                      fontSize: TSizes.lg - 4,
                      color: !dark
                          ? Colors.black.withOpacity(0.3)
                          : Colors.white.withOpacity(0.3),
                    ),
                  ),
                  const SizedBox(height: TSizes.defaultSpace),
                  TSearchContainer(),
                  const SizedBox(height: TSizes.spaceBtwSections),
                  THomeCategories(),
                  const SizedBox(height: TSizes.spaceBtwSections + 8),
                  TSectionHeading(
                    title: TTexts.newArrival,
                    buttonTitle: TTexts.seeAll,
                    showActionButton: true,
                    onPressed: () {},
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  ContainerCategories(
                    widget: TProductsContainer(
                      onTap: () {},
                      colorContainer: Color(0xFFFFFAF6).withOpacity(0.56),
                      nameProduct: TTexts.arrivalText1,
                      price: "\$165",
                      textImage: TImages.arrival1,
                    ),
                    height: 190,
                    itemCount: 3,
                  ),
                  const SizedBox(height: TSizes.spaceBtwSections),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
