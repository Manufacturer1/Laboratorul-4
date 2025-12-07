import '../../domain/entities/chef_entity.dart';

class ChefModel {
  final String name;
  final String profileImage;
  final String location;
  bool isFollowing;

  ChefModel({
    required this.name,
    required this.profileImage,
    required this.location,
    required this.isFollowing,
  });

  factory ChefModel.fromJson(Map<String, dynamic> json) {
    return ChefModel(
      name: json['name'] ?? '',
      profileImage: json['profile_image'] ?? '',
      location: json['location'] ?? '',
      isFollowing: json['is_following'] ?? false,
    );
  }
  ChefEntity toEntity() {
    return ChefEntity(
      name: name,
      profileImage: profileImage,
      location: location,
      isFollowing: isFollowing,
    );
  }
}