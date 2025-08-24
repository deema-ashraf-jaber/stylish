import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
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
      child: Container(
        child: Column(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    labelText: TTexts.name,
                    labelStyle: Theme.of(context).textTheme.labelMedium,
                    prefixIcon: Container(
                      margin: EdgeInsets.only(left: 8, bottom: 6, top: 6),
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: dark
                            ? Color(0xFF2c2c2c)
                            : TColors.SecondaryColor, // لون خلفية الأيقونة
                      ),
                      child: Icon(
                        Icons.person,
                        color: TColors.PrimaryColor, // لون الأيقونة
                      ),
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
                    prefixIcon: Container(
                      margin: EdgeInsets.only(left: 8, bottom: 6, top: 6),
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: dark
                            ? Color(0xFF2c2c2c)
                            : TColors.SecondaryColor, // لون خلفية الأيقونة
                      ),
                      child: Icon(
                        Icons.email_outlined,
                        color: TColors.PrimaryColor, // لون الأيقونة
                      ),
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
                    prefixIcon: Container(
                      margin: EdgeInsets.only(left: 8, bottom: 6, top: 6),
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: dark
                            ? Color(0xFF2c2c2c)
                            : TColors.SecondaryColor, // لون خلفية الأيقونة
                      ),
                      child: Icon(
                        Icons.lock,
                        color: TColors.PrimaryColor, // لون الأيقونة
                      ),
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
      ),
    );
  }
}
