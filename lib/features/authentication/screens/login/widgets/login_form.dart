import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stylish/common/widgets/custom_shapes/containers/container_icon.dart';
import 'package:stylish/features/authentication/screens/password_configuration/forget_password.dart';
import 'package:stylish/navigation_menu.dart';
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

            const SizedBox(height: TSizes.spaceBtwInputFields),
            TextFormField(
              obscureText: true,
              decoration: InputDecoration(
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
                  onPressed: () => Get.to(() => const ForgetPasswordScreen()),
                  child: Text(TTexts.forgetPassword),
                ),
              ],
            ),
            const SizedBox(height: TSizes.spaceBtwSections),
            ElevatedButton(
              onPressed: () => Get.to(() => const NavigationMenu()),
              style: ElevatedButton.styleFrom(
                foregroundColor: dark ? Colors.black : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(133), // حواف منحنية
                ),
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 79),
              ),
              child: Text(TTexts.loginTitle),
            ),
          ],
        ),
      ),
    );
  }
}
