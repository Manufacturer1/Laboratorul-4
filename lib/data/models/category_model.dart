import '../../domain/entities/category_entity.dart';

class CategoryModel {
  final int id;
  final String name;
  bool selected;

  CategoryModel({
    required this.id,
    required this.name,
    required this.selected
});
  factory CategoryModel.fromJson(Map<String,dynamic> json){
    return CategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      selected: json['selected'] ?? false,
    );
  }
  CategoryEntity toEntity() {
    return CategoryEntity(id: id, name: name, selected: selected);
  }
}