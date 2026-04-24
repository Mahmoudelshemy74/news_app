import 'package:dio/dio.dart';
import 'package:news_app/data/models/article_respone.dart';
class ApiClient {
  Dio dio = Dio();
  String baseUrl = "https://newsapi.org";
  Future<ArticlesRespone> getNews() async {
    dio.options.baseUrl = baseUrl;
    dio.options.headers = {"Authorization": "f793a896edfb490c8566fb059f1b5027"};
    dio.options.connectTimeout = Duration(seconds: 30);
    dio.options.receiveTimeout = Duration(seconds: 30);
    var response = await dio.get(
      "$baseUrl/v2/everything",
      queryParameters: {"q": "keyword"},
    );
    var data = ArticlesRespone.fromJson(response.data);
    return data;
  }
}
