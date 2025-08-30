import 'package:flutter/material.dart';
import 'package:stylish/common/widgets/custom_shapes/containers/container_icon.dart';
import 'package:stylish/utils/constants/colors.dart';

class TCartCounterIcon extends StatelessWidget {
  const TCartCounterIcon({super.key, required this.onPressed});
  // final Color? iconColor;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: InkWell(
            onTap: onPressed,
            child: ContainerIcon(
              // onPressed: onPressed,
              icon: Icons.notifications_sharp,
              iconColorLight: Color(0xFFBBBABA),
              iconColorDark: Colors.black,
              backgroundColorLight: Colors.white,
              backgroundColorDark: Color(0xFF2c2c2c),
            ),
          ),
        ),
        Positioned(
          right: 41,
          bottom: 27,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: TColors.PrimaryColor,
              borderRadius: BorderRadius.circular(100),
              border: BoxBorder.all(color: Colors.white, width: 1.5),
            ),
            child: Center(
              child: Text(
                "2",
                style: Theme.of(context).textTheme.labelLarge!.apply(
                  color: Colors.white,
                  fontSizeFactor: 0.7,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
