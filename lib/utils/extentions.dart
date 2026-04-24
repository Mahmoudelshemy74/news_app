import 'package:flutter/material.dart';
import 'package:news_app/core/providers/app_config_provider.dart';
import 'package:provider/provider.dart';

extension Extentions on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;
}

extension WhiteSpace on num {
  SizedBox get verticalSpace => SizedBox(height: toDouble());
  SizedBox get horizontalSpace => SizedBox(width: toDouble());
}

extension PaddingExtention on Widget {
  Padding withHorizontalPadding(padding) => Padding(
    padding: .symmetric(horizontal: padding.toDouble()),
    child: this,
  );
  Padding withVerticalPadding(padding) => Padding(
    padding: .symmetric(vertical: padding.toDouble()),
    child: this,
  );
}

extension StringExtention on String {
  String getImagePath(BuildContext context) =>
      "assets/images/${Provider.of<AppConfigProvider>(context).isDark ? "dark" : "light"}/$this";
}
