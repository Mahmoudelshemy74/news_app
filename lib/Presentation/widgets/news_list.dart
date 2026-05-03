// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:news_app/Presentation/home/tabs/news_tab/news_tab_view_model.dart';
import 'package:news_app/Presentation/screens/article_card.dart';
import 'package:news_app/Presentation/screens/article_details.dart';
import 'package:news_app/data/models/articles_response.dart';

import 'package:news_app/utils/extentions.dart';

class NewsList extends StatefulWidget {

   const NewsList({super.key});
  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<NewsTabViewModel>(
      builder: (context, viewModel, child) => 
       Column(
        children: [
          DefaultTabController(
            length: viewModel.sources.length,
            child: TabBar(
              onTap: (index) {
                 viewModel.loadArticles(index);
              },
              isScrollable: true,
              tabs: viewModel.sources.map((source) => Tab(text: source.id)).toList(),
              dividerHeight: 0,
              tabAlignment: TabAlignment.start,
            ).withVerticalPadding(16),
          ),
          Expanded(
            child: LayoutBuilder(
              
              builder: (_, _) {
                if (viewModel.articlesIsLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (viewModel.articlesErrorMessage != null) {
                  return const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.error_outline, size: 48, color: Colors.red),
                        SizedBox(height: 12),
                        Text("Something went wrong"),
                      ],
                    ),
                  );
                }
                final articles = viewModel.articles;
                if (articles.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.article_outlined, size: 48),
                        SizedBox(height: 12),
                        Text("No articles found"),
                      ],
                    ),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  itemCount: articles.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) => ArticleCard(
                    article: articles[index],
                    onTap: () => _openDetails(context, articles[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _openDetails(BuildContext context, ArticleResponse article) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ArticleDetailsScreen(article: article)),
    );
  }
}
