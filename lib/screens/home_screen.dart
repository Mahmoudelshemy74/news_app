import 'package:flutter/material.dart';
import 'package:news_app/Ui/home/tabs/home_tab.dart';
import 'package:news_app/Ui/widgets/drawer.dart';
import 'package:news_app/core/providers/app_config_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/homeScreen';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String title = "Home" ;
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(title),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
      ),
      drawer: HomeScreenDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: provider.toggleThemeMode,
        child: const Icon(Icons.color_lens),
      ),
      body:  HomeTab(),
    );
  }
}
