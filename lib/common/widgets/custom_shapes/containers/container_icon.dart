import 'package:flutter/material.dart';

import '../../../../utils/helpers/helper_functions.dart';

class ContainerIcon extends StatelessWidget {
  const ContainerIcon({
    super.key,
    required this.icon,
    required this.iconColorLight,
    required this.iconColorDark,
    required this.backgroundColorLight,
    required this.backgroundColorDark,
    this.onPressed,
  });

  final IconData icon;
  final Color iconColorLight;
  final Color iconColorDark;
  final Color backgroundColorLight;
  final Color backgroundColorDark;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return InkWell(
      onTap: onPressed,
      child: Container(
        margin: EdgeInsets.only(right: 9, bottom: 6, top: 6, left: 8),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: dark
              ? backgroundColorDark
              : backgroundColorLight, // لون خلفية الأيقونة
        ),
        child: Icon(
          icon,
          color: iconColorLight, // لون الأيقونة
        ),
      ),
    );
  }
}
