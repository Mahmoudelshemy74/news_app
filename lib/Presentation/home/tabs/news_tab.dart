import 'package:flutter/material.dart';
import 'package:news_app/presentation/widgets/news_list.dart';
import 'package:news_app/data/api/api_client.dart';
import 'package:news_app/data/models/category.dart';
import 'package:news_app/data/models/sources_response.dart';

class NewsTab extends StatefulWidget {
  final Category category;
  const NewsTab({super.key, required this.category});

  @override
  State<NewsTab> createState() => _NewsTabState();
}

class _NewsTabState extends State<NewsTab> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourcesResponse>(
      future: ApiClient.instance.getSources(widget.category),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Something went wrong"));
        } else {
          var sources = snapshot.data!.sources;
          if (sources.isEmpty) {
            return Center(child: Text("No sources found"));
          }
          return NewsList(sources: sources);
        }
      },
    );
  }
}
