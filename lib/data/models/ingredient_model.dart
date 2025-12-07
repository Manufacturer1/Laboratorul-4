import '../../domain/entities/ingredient_entity.dart';

class IngredientModel{
  final int id;
  final String name;
  final String quantity;
  final String icon;

  IngredientModel({
    required this.id,
    required this.name,
    required this.quantity,
    required this.icon,
  });

  factory IngredientModel.fromJson(Map<String, dynamic> json) {
    return IngredientModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? '',
      icon: json['icon'] ?? '',
    );
  }
  IngredientEntity toEntity() {
    return IngredientEntity(
      id: id,
      name: name,
      quantity: quantity,
      icon: icon,
    );
  }
}