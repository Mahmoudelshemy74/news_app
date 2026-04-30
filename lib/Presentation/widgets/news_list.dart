import 'package:flutter/material.dart';
import 'package:news_app/Presentation/widgets/article_card_for_new_search.dart';
import 'package:news_app/data/api/api_client.dart';
import 'package:news_app/data/models/articles_response.dart';
import 'package:news_app/data/models/sources_response.dart';
import 'package:news_app/utils/extentions.dart';

class NewsList extends StatefulWidget {
  final List<Source> sources;
  const NewsList({super.key, required this.sources});

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  late Source selectedSource;

  @override
  void initState() {
    super.initState();
    selectedSource = widget.sources.first;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DefaultTabController(
          length: widget.sources.length,
          child: TabBar(
            onTap: (index) {
              setState(() {
                selectedSource = widget.sources[index];
              });
            },
            isScrollable: true,
            tabs: widget.sources.map((source) => Tab(text: source.id)).toList(),
            dividerHeight: 0,
            tabAlignment: TabAlignment.start,
          ).withVerticalPadding(16),
        ),
        Expanded(
          child: FutureBuilder<ArticlesResponse>(
            future: ApiClient.instance.getArticles(selectedSource.id ?? ""),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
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
              final articles = snapshot.data!.articles;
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
                separatorBuilder: (_, _) => const SizedBox(height: 16),
                itemBuilder: (context, index) =>
                    ArticleCardForNewSearch(article: articles[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}