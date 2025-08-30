import 'package:flutter/material.dart';

class ContainerCategories extends StatelessWidget {
  const ContainerCategories({
    super.key,
    required this.widget,
    required this.height,
    required this.itemCount,
  });
  final Widget widget;
  final double height;
  final int itemCount;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: itemCount,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          return widget;
        },
      ),
    );
  }
}
