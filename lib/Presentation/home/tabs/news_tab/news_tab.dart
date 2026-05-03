import 'package:flutter/material.dart';
import 'package:news_app/Presentation/home/tabs/news_tab/news_tab_view_model.dart';
import 'package:news_app/presentation/widgets/news_list.dart';

import 'package:news_app/data/models/category.dart';

import 'package:provider/provider.dart';

class NewsTab extends StatefulWidget {
  final Category category;

  const NewsTab({super.key, required this.category});

  @override
  State<NewsTab> createState() => _NewsTabState();
}

class _NewsTabState extends State<NewsTab> with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    newsTabViewModel.loadSources();
  }

  late NewsTabViewModel newsTabViewModel = NewsTabViewModel(widget.category);
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: newsTabViewModel,
      child: Consumer<NewsTabViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (viewModel.errorMessage != null) {
            return Center(child: Text(viewModel.errorMessage!));
          }
          if (viewModel.sources.isEmpty) {
            return Center(child: Text("No sources found"));
          }
          return NewsList();
        },
      ),
    );
  }
}
