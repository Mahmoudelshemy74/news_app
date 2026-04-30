import 'package:flutter/material.dart';
import 'package:news_app/Presentation/home/models/current_tab.dart';
import 'package:news_app/Presentation/home/models/home_view_model.dart';
import 'package:news_app/Presentation/widgets/drawer.dart';
import 'package:news_app/Presentation/home/tabs/home_tab.dart';
import 'package:news_app/Presentation/home/tabs/news_tab.dart';
import 'package:news_app/core/providers/app_config_provider.dart';
import 'package:news_app/data/Features/Search/news_search_delegate.dart';
import 'package:news_app/data/api/api_client.dart';
import 'package:provider/provider.dart';
class HomeScreen extends StatefulWidget {
  static const routeName = '/homeScreen';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeViewModel homeViewModel = HomeViewModel();
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    return ChangeNotifierProvider.value(
      value: homeViewModel,
      child: Consumer<HomeViewModel>(
        builder: (context, viewModel, child) => Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              viewModel.appBarTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            actions: [
              IconButton(
                onPressed: () => showSearch(
                  context: context,
                  delegate: NewsSearchDelegate(),
                ),
                icon: const Icon(Icons.search),
              ),
            ],
          ),
          drawer: HomeScreenDrawer(
            onHomePress: () {
              homeViewModel.changeSelectedCategory(null);
              ApiClient.instance.resetApi();
            },
          ),
          body: switch (viewModel.selectedTab) {
            SelectedTab.homeTab => HomeTab(
              onCategorySelected: (category) {
                homeViewModel.changeSelectedCategory(category);
              },
            ),
            SelectedTab.newsTab => NewsTab(
              category: viewModel.selectedCategory!,
            ),
          },
          floatingActionButton: FloatingActionButton(
            onPressed: provider.toggleThemeMode,
            child: const Icon(Icons.color_lens),
          ),
        ),
      ),
    );
  }
}