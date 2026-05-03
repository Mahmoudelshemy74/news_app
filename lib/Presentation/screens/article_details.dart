import 'package:flutter/material.dart';
import 'package:news_app/data/models/articles_response.dart';
import 'package:news_app/utils/extentions.dart';

class ArticleDetailsScreen extends StatelessWidget {
  static const routeName = '/articleDetails';
  final ArticleResponse article;
  const ArticleDetailsScreen({super.key, required this.article});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: article.urlToImage != null
                  ? Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          article.urlToImage!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: context.colorScheme.primary,
                            child: const Center(
                              child: Icon(
                                Icons.broken_image_outlined,
                                size: 64,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  : Container(
                      color: Colors.grey.shade200,
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 64,
                          color: Colors.grey,
                        ),
                      ),
                    ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (article.description != null)
                    Text(
                      article.description!,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        height: 1.6,
                        color: context.colorScheme.onSurface,
                      ),
                    ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (article.description != null)
                    Text(
                      article.content!,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        height: 1.6,
                        color: context.colorScheme.onSurface.withAlpha(100),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}