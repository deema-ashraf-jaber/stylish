import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';
import 'container_icon.dart';

class TSearchContainer extends StatelessWidget {
  const TSearchContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return TextFormField(
      decoration: InputDecoration(
        hint: Padding(
          padding: const EdgeInsets.only(left: TSizes.defaultSpace - 4),
          child: Row(
            children: [
              Icon(
                Icons.search,
                color: dark
                    ? Colors.white.withOpacity(0.3)
                    : Colors.black.withOpacity(0.3),
              ),
              const SizedBox(width: 8),
              Text(
                TTexts.search,
                style: TextStyle(
                  color: dark
                      ? Colors.white.withOpacity(0.7)
                      : Colors.black.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
        suffixIcon: ContainerIcon(
          onPressed: () {},
          icon: Icons.tune,
          iconColorLight: Colors.white,
          iconColorDark: Colors.black,
          backgroundColorLight: TColors.PrimaryColor,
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
          borderSide: BorderSide(color: dark ? Colors.black : Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: dark ? Colors.black : Colors.white),
        ),
      ),
      //search
    );
  }
}
