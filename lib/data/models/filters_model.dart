class FiltersModel {
  final String searchPlaceholder;

  FiltersModel({
    required this.searchPlaceholder,
  });

  factory FiltersModel.fromJson(Map<String, dynamic> json) {
    return FiltersModel(
      searchPlaceholder: json['search_placeholder'] ?? '',
    );
  }
}
