import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:stylish/features/authentication/screens/password_configuration/reset_password.dart';
import 'package:stylish/utils/constants/sizes.dart';
import 'package:stylish/utils/constants/text_strings.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/helpers/helper_functions.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? Color(0xff121212) : TColors.backgroundColor,
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Heading
            Text(
              TTexts.forgetPasswordTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: TSizes.spaceBtwItems),
            Text(
              TTexts.forgetPasswordSubTitle,
              style: Theme.of(context).textTheme.labelMedium,
            ),
            SizedBox(height: TSizes.spaceBtwSections * 2),

            /// Text Field
            TextFormField(
              decoration: InputDecoration(
                labelText: TTexts.email,
                labelStyle: Theme.of(context).textTheme.labelMedium,
                prefixIcon: Container(
                  margin: EdgeInsets.only(left: 8, bottom: 6, top: 6),
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: dark
                        ? Color(0xFF2c2c2c)
                        : TColors.SecondaryColor, // لون خلفية الأيقونة
                  ),
                  child: Icon(
                    Iconsax.direct_right,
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

            SizedBox(height: TSizes.spaceBtwItems),

            /// Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(133),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 43, vertical: 19),
                  foregroundColor: dark ? Colors.black : Colors.white,
                ),
                onPressed: () => Get.off(() => const ResetPasswordScreen()),
                child: Text(
                  TTexts.submit,
                  style: TextStyle(color: dark ? Colors.black : Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
