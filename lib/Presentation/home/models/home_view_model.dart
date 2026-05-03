
import 'package:news_app/Presentation/home/home_screen_navigator.dart';
import 'package:news_app/Presentation/home/models/current_tab.dart';
import 'package:news_app/core/base/base_view_model.dart';
import 'package:news_app/data/models/category.dart';

class HomeViewModel extends BaseViewModel <HomeScreenNavigator>{
  Category? selectedCategory;
  String appBarTitle = "Home";
  SelectedTab selectedTab = SelectedTab.homeTab;
  void changeSelectedCategory(Category? selectedCategory) {
    this.selectedCategory = selectedCategory;
    appBarTitle = selectedCategory?.name ?? "Home";
    if(selectedCategory == null){
      selectedTab = SelectedTab.homeTab;
      navigator?.closeDrawer();
    }else{
      selectedTab = SelectedTab.newsTab;
    }
    notifyListeners();
  }
  

  
}
