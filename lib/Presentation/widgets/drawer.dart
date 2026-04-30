import 'package:flutter/material.dart';
import 'package:news_app/utils/extentions.dart';

class HomeScreenDrawer extends StatelessWidget {
  const HomeScreenDrawer({required this.onHomePress, super.key});
  final Function onHomePress;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onSurface,
            ),
            child: Center(
              child: Text(
                "News App",
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.surface,
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              onHomePress();
            },
            child: Row(
              children: [
                Icon(
                  Icons.home,
                  color: context.colorScheme.primary,
                ).withHorizontalPadding(4),
                Text(
                  "Go to Home",
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: context.colorScheme.primary,
                  ),
                ),
              ],
            ).withHorizontalPadding(14).withVerticalPadding(8),
          ),
        ],
      ),
    );
  }
}
