import '../../domain/entities/new_recipe_entity.dart';

class NewRecipeModel {
  final int id;
  final String name;
  final double rating;
  final String author;
  final String time;
  final String image;
  final String authorImage;

  NewRecipeModel({
    required this.id,
    required this.name,
    required this.rating,
    required this.author,
    required this.time,
    required this.image,
    required this.authorImage,
  });

  factory NewRecipeModel.fromJson(Map<String, dynamic> json) {
    return NewRecipeModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      author: json['author'] ?? '',
      time: json['time'] ?? '',
      image: json['image'] ?? '',
      authorImage: json['author_image'] ?? '',
    );
  }
  NewRecipeEntity toEntity() {
    return NewRecipeEntity(
      id: id,
      name: name,
      rating: rating,
      author: author,
      time: time,
      image: image,
      authorImage: authorImage,
    );
  }
}