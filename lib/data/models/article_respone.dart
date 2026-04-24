// 1. Model for the Main Response
class ArticlesRespone {
  final String? status;
  final int? totalResults;
  final List<Article>? articles;

  ArticlesRespone({this.status, this.totalResults, this.articles});

  factory ArticlesRespone.fromJson(Map<String, dynamic> json) {
    return ArticlesRespone(
      status: json['status'] as String?,
      totalResults: json['totalResults'] as int?,
      articles: json['articles'] != null
          ? (json['articles'] as List)
                .map((articleJson) => Article.fromJson(articleJson))
                .toList()
          : null,
    );
  }
}

// 2. Model for each Article
class Article {
  final Source? source;
  final String? author;
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;

  Article({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      source: json['source'] != null ? Source.fromJson(json['source']) : null,
      author: json['author'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      url: json['url'] as String?,
      urlToImage: json['urlToImage'] as String?,
      publishedAt: json['publishedAt'] as String?,
      content: json['content'] as String?,
    );
  }
}

// 3. Model for the Source
class Source {
  final String? id;
  final String? name;

  Source({this.id, this.name});

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(id: json['id'] as String?, name: json['name'] as String?);
  }
}
