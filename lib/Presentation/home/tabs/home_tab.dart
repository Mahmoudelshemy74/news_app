import 'package:flutter/material.dart';
import 'package:news_app/data/models/category.dart';
import 'package:news_app/utils/extentions.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key, required this.onCategorySelected});
  final Function(Category) onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(18),
      itemBuilder: (context, index) => InkWell(
        onTap: () => onCategorySelected(categories[index]),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
              child: Image.asset(
                categories[index].imageUrl.getImagePath(context),
              ),
            ),
            Positioned.fill(
              child: Row(
                children: [
                  index % 2 == 0
                      ? Expanded(child: 0.horizontalSpace)
                      : 0.horizontalSpace,
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          categories[index].name,
                          style: TextStyle(
                            fontSize: 24,
                            color: context.colorScheme.surface,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(
                              Radius.circular(100),
                            ),
                            color: context.colorScheme.surface.withAlpha(80),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: index % 2 == 0
                                ? [
                                    Text(
                                      "View All",
                                      style: context.textTheme.labelLarge
                                          ?.copyWith(fontSize: 24),
                                    ).withHorizontalPadding(16),
                                    Container(
                                      padding: const EdgeInsets.all(8.0),
                                      decoration: const BoxDecoration(
                                        color: Colors.black,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.arrow_forward_ios,
                                        color: Colors.white,
                                        size: 16.0,
                                      ),
                                    ).withHorizontalPadding(4),
                                  ]
                                : [
                                    Container(
                                      padding: const EdgeInsets.all(8.0),
                                      decoration: const BoxDecoration(
                                        color: Colors.black,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.arrow_back_ios,
                                        color: Colors.white,
                                        size: 16.0,
                                      ),
                                    ).withHorizontalPadding(4),
                                    Text(
                                      "View All",
                                      style: context.textTheme.labelLarge
                                          ?.copyWith(fontSize: 24),
                                    ).withHorizontalPadding(16),
                                  ],
                          ),
                        ).withVerticalPadding(10),
                      ],
                    ),
                  ),
                  index % 2 != 0
                      ? Expanded(child: 0.horizontalSpace)
                      : 0.horizontalSpace,
                ],
              ),
            ),
          ],
        ),
      ),
      separatorBuilder: (context, index) => 16.verticalSpace,
      itemCount: categories.length,
    );
  }
}
