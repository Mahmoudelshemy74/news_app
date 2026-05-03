import 'package:flutter/material.dart';
import 'package:news_app/Presentation/home/home_screen_navigator.dart';

abstract class BaseNavigator {}

abstract class BaseViewModel<N extends BaseNavigator> extends ChangeNotifier {
  N? navigator;
}
