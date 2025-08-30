import 'package:flutter/material.dart';
import 'package:stylish/common/widgets/custom_shapes/containers/container_categories.dart';

import '../../../../../common/widgets/image_text_widgets/vertical_image_text.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/text_strings.dart';

class THomeCategories extends StatelessWidget {
  const THomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return ContainerCategories(
      widget: TVerticalImageText(
        image: TImages.dress,
        title: TTexts.dress,
        backgroudColorLight: Colors.white,
        backgroudColorDark: Colors.black,
        onTap: () {},
      ),
      height: 80,
      itemCount: 4,
    );
  }
}
