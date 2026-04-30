import 'package:flutter/material.dart';
import 'package:news_app/core/providers/app_config_provider.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/core/theme/theme.dart';
import 'package:news_app/Presentation/home/home_screen.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(const NewsApp());
}
class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppConfigProvider(),
      child: Consumer<AppConfigProvider>(
        builder: (context, appConfigProvider, child) => MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme(colors: LightThemeColors()).theme,
          darkTheme: AppTheme(colors: DarkThemeColors()).theme,
          themeMode: appConfigProvider.themeMode,
          routes: {HomeScreen.routeName: (context) => const HomeScreen()},
          initialRoute: HomeScreen.routeName,
        ),
      ),
    );
  }
}
