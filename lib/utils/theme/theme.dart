import 'package:flutter/material.dart';
import 'package:stylish/utils/theme/custom_themes/appbar_theme.dart';
import 'package:stylish/utils/theme/custom_themes/bottom_sheet_theme.dart';
import 'package:stylish/utils/theme/custom_themes/checkbox_theme.dart';
import 'package:stylish/utils/theme/custom_themes/chip_theme.dart';
import 'package:stylish/utils/theme/custom_themes/elevated_button_theme.dart';
import 'package:stylish/utils/theme/custom_themes/outlined_botton_theme.dart';
import 'package:stylish/utils/theme/custom_themes/text_field_theme.dart';
import 'package:stylish/utils/theme/custom_themes/text_theme.dart';

class TAppTheme {
  TAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: "Poppins",
    brightness: Brightness.light,
    primaryColor: Color(0xFFF67952),
    scaffoldBackgroundColor: Colors.white,
    textTheme: TTextTheme.lightTextTheme,
    chipTheme: TChipTheme.lightChipTheme,
    elevatedButtonTheme: TElevatedButtonTheme.lightElevatedButtonTheme,
    appBarTheme: TAppBarTheme.lightAppBarTheme,
    bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
    checkboxTheme: TCheckboxTheme.lightCheckboxTheme,
    outlinedButtonTheme: TOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: TTextFormFieldTheme.lightInputDecorationTheme,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Gorditas',
    brightness: Brightness.dark,
    primaryColor: Color(0xFFF67952),
    scaffoldBackgroundColor: Colors.black,
    textTheme: TTextTheme.darkTextTheme,
    elevatedButtonTheme: TElevatedButtonTheme.darkElevatedButtonTheme,
    appBarTheme: TAppBarTheme.darkAppBarTheme,
    bottomSheetTheme: TBottomSheetTheme.darkBottomSheetTheme,
    checkboxTheme: TCheckboxTheme.darkCheckboxTheme,
    outlinedButtonTheme: TOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: TTextFormFieldTheme.darkInputDecorationTheme,
  );
}
