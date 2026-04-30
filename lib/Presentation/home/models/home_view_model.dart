import 'package:flutter/material.dart';
import 'package:news_app/Presentation/home/models/current_tab.dart';
import 'package:news_app/data/models/category.dart';

class HomeViewModel extends ChangeNotifier {
  Category? selectedCategory;
  String appBarTitle = "Home";
  SelectedTab selectedTab = SelectedTab.homeTab;
  void changeSelectedCategory(Category? selectedCategory) {
    this.selectedCategory = selectedCategory;
    appBarTitle = selectedCategory?.name ?? "Home";
    
    if(selectedCategory == null){
      selectedTab = SelectedTab.homeTab;
    }else{
      selectedTab = SelectedTab.newsTab;
    }
    notifyListeners();
  }
}
