class Category {
  final String id;
  final String name;
  final String imageUrl;
  Category({required this.id, required this.name, required this.imageUrl});
}

List<Category> categories = [
  Category(id: "general", name: "General", imageUrl: "general.png"),
  Category(id: "business", name: "Business", imageUrl: "busniess.png"),
  Category(id: "Sport", name: "Sport", imageUrl: "sport.png"),
  Category(id: "technology", name: "Technology", imageUrl: "technology.png"),
  Category(
    id: "entertainment",
    name: "Entertainment",
    imageUrl: "entertainment.png",
  ),
  Category(id: "health", name: "Health", imageUrl: "helth.png"),
  Category(id: "Science", name: "Science", imageUrl: "science.png"),
];
