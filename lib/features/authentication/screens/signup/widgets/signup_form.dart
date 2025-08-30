import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:stylish/common/widgets/custom_shapes/containers/container_icon.dart';
import 'package:stylish/features/authentication/screens/signup/verify_email.dart';
import 'package:stylish/features/authentication/screens/signup/widgets/terms_conditions_checkbox.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class TSignupForm extends StatelessWidget {
  const TSignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return Form(
      child: Column(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: TTexts.name,
                  labelStyle: Theme.of(context).textTheme.labelMedium,
                  prefixIcon: ContainerIcon(
                    icon: Icons.person,
                    iconColorLight: TColors.PrimaryColor,
                    iconColorDark: TColors.PrimaryColor,
                    backgroundColorLight: TColors.SecondaryColor,
                    backgroundColorDark: Color(0xFF2c2c2c),
                  ),
                  filled: true,
                  fillColor: dark ? Colors.black : Colors.white,
                  contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: dark ? Colors.black : Colors.white,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: dark ? Colors.black : Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: TSizes.spaceBtwItems - 6),
              TextFormField(
                decoration: InputDecoration(
                  labelText: TTexts.email,
                  labelStyle: Theme.of(context).textTheme.labelMedium,
                  prefixIcon: ContainerIcon(
                    icon: Icons.email_outlined,
                    iconColorLight: TColors.PrimaryColor,
                    iconColorDark: TColors.PrimaryColor,
                    backgroundColorLight: TColors.SecondaryColor,
                    backgroundColorDark: Color(0xFF2c2c2c),
                  ),
                  filled: true,
                  fillColor: dark ? Colors.black : Colors.white,
                  contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: dark ? Colors.black : Colors.white,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: dark ? Colors.black : Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: TSizes.spaceBtwItems - 6),
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  suffixIcon: Icon(Iconsax.eye_slash),
                  labelText: TTexts.password,
                  labelStyle: Theme.of(context).textTheme.labelMedium,
                  prefixIcon: ContainerIcon(
                    icon: Icons.lock,
                    iconColorLight: TColors.PrimaryColor,
                    iconColorDark: TColors.PrimaryColor,
                    backgroundColorLight: TColors.SecondaryColor,
                    backgroundColorDark: Color(0xFF2c2c2c),
                  ),
                  filled: true,
                  fillColor: dark ? Colors.black : Colors.white,
                  contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: dark ? Colors.black : Colors.white,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: dark ? Colors.black : Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: TSizes.spaceBtwSections),

          /// Terms&Conditions Checkbox
          TTermsAndConditionsCheckBox(),

          const SizedBox(height: TSizes.spaceBtwSections),

          ElevatedButton(
            onPressed: () => Get.to(() => VerifyEmailScreen()),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(133), // حواف منحنية
              ),
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 72),
            ),
            child: Text(TTexts.signupTitle),
          ),
        ],
      ),
    );
  }
}
