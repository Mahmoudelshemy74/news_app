import 'package:flutter/material.dart';

abstract class AppColors {
  Color get primary;
  Color get onPrimary;
  Color get secondary;
  Color get onSecondary;
  Color get error;
  Color get onError;
  Color get surface;
  Color get onSurface;
  Brightness get brightness; 
}

class DarkThemeColors extends AppColors {
  @override
  Brightness get brightness => Brightness.dark; 

  @override
  Color get primary => Color(0xFFFFFFFF);

  @override
  Color get onPrimary => Color(0xff171717);

  @override
  Color get secondary => Color(0xff171717);

  @override
  Color get onSecondary => Color(0xFFFFFFFF);

  @override
  Color get error => Color(0xFFB00020);

  @override
  Color get onError => Colors.white;

  @override
  Color get surface => Color(0xff171717);

  @override
  Color get onSurface => Color(0xFFFFFFFF);
}

class LightThemeColors extends AppColors {
  @override
  Brightness get brightness => Brightness.light; 

  @override
  Color get primary => Color(0xff171717);

  @override
  Color get onPrimary => Color(0xFFFFFFFF);

  @override
  Color get secondary => Color(0xFFFFFFFF);

  @override
  Color get onSecondary => Color(0xff171717);

  @override
  Color get error => Color(0xFFB00020);

  @override
  Color get onError => Colors.white;

  @override
  Color get surface => Color(0xFFFFFFFF);

  @override
  Color get onSurface => Color(0xff171717);
}