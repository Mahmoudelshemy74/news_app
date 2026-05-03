import 'package:flutter/material.dart';
import 'package:news_app/data/api/api_client.dart';
import 'package:news_app/data/models/articles_response.dart';
import 'package:news_app/data/models/category.dart';
import 'package:news_app/data/models/sources_response.dart';

class NewsTabViewModel extends ChangeNotifier {
   final Category category; 
   NewsTabViewModel(this.category);
   List<Source> sources =[];
   String? errorMessage ;
  bool isLoading = false;
  Future<void>loadSources() async{
    isLoading = true;
    notifyListeners();
    try{
      var response = await ApiClient.instance.getSources(category);
      sources = response.sources?? [];
      if(sources.isEmpty){
        errorMessage = "No sources found";
        notifyListeners();
        return;
      }
      
      loadArticles(0);
    }catch(e){
      errorMessage = e.toString();
      notifyListeners();
    }finally{
      isLoading = false ;
      notifyListeners();
    }
  }
  List <ArticleResponse> articles = [];
  bool articlesIsLoading = false;
  String? articlesErrorMessage ;
  Future<void> loadArticles(int index) async{
     var selectedSource = sources[index];
    articlesIsLoading = true;
    notifyListeners();
    try{
      var response = await ApiClient.instance.getArticles(selectedSource.id ?? "");
      articles = response.articles ??[];
    }catch(e){
      articlesErrorMessage= e.toString();
      notifyListeners();
    }finally{
      articlesIsLoading = false ;
      notifyListeners();
    }
  }
}