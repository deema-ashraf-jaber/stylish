import 'package:flutter/material.dart';
import 'package:stylish/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:stylish/utils/constants/sizes.dart';

import '../../../../../utils/device/device_utility.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class THomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const THomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return AppBar(
      //sort
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.place_outlined,
            color: dark ? Colors.white : Colors.black,
            size: TSizes.iconMd - 4,
          ),
          Text(
            "15/2 New Texas",
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ],
      ),
      actions: [TCartCounterIcon(onPressed: () {})],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(TDeviceUtils.getAppBarHeight());
}
