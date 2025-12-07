import '../../domain/entities/serving_entity.dart';

class ServingModel {
  final String serves;
  final int totalItems;

  ServingModel({required this.serves, required this.totalItems});

  factory ServingModel.fromJson(Map<String, dynamic> json) {
    return ServingModel(
      serves: json['serves'] ?? '',
      totalItems: json['total_items'] ?? 0,
    );
  }
  ServingEntity toEntity() {
    return ServingEntity(
      serves: serves,
      totalItems: totalItems,
    );
  }
}