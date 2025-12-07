class TabModel {
  final String name;
  bool active;

  TabModel({required this.name, required this.active});

  factory TabModel.fromJson(Map<String, dynamic> json) {
    return TabModel(
      name: json['name'] ?? '',
      active: json['active'] ?? false,
    );
  }
}