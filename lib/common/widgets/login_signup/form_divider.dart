import 'package:flutter/material.dart';

import '../../../utils/helpers/helper_functions.dart';

class TFormDivider extends StatelessWidget {
  const TFormDivider({super.key, required this.dividerText});

  final String dividerText;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Divider(
            color: dark ? Colors.black : Color(0xff232E24).withOpacity(0.6),
            thickness: 1,
            indent: 60,
            endIndent: 20,
          ),
        ),
        Text(dividerText, style: Theme.of(context).textTheme.bodyMedium),
        Flexible(
          child: Divider(
            color: dark ? Colors.black : Color(0xff232E24).withOpacity(0.6),
            thickness: 1,
            indent: 20,
            endIndent: 60,
          ),
        ),
      ],
    );
  }
}
