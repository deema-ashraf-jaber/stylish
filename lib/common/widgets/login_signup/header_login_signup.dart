import 'package:flutter/material.dart';

class THeaders extends StatelessWidget {
  const THeaders({super.key, required this.titleText, required this.image});

  final String titleText;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image(height: 62, width: 54, image: AssetImage(image)),
        Text(titleText, style: Theme.of(context).textTheme.headlineLarge),
      ],
    );
  }
}
