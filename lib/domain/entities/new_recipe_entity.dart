class NewRecipeEntity {
  final int id;
  final String name;
  final double rating;
  final String author;
  final String time;
  final String image;
  final String authorImage;

  NewRecipeEntity({
    required this.id,
    required this.name,
    required this.rating,
    required this.author,
    required this.time,
    required this.image,
    required this.authorImage,
  });
}