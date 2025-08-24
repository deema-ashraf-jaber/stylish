import 'package:flutter/material.dart';
import 'package:stylish/utils/constants/colors.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class TLoginForm extends StatelessWidget {
  const TLoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Form(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: TSizes.spaceBtwSections),
        child: Column(
          children: [
            //Email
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

            const SizedBox(height: TSizes.spaceBtwInputFields),
            TextFormField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: TTexts.password,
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

            const SizedBox(height: TSizes.spaceBtwInputFields / 2),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Remember Me
                Row(
                  children: [
                    Checkbox(value: true, onChanged: (value) {}),
                    Text(TTexts.rememberMe),
                  ],
                ),

                /// Forget Password
                TextButton(
                  onPressed: () {},
                  child: Text(TTexts.forgetPassword),
                ),
              ],
            ),
            const SizedBox(height: TSizes.spaceBtwSections),
            ElevatedButton(
              onPressed: () {},
              child: Text(TTexts.loginTitle),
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
    );
  }
}
