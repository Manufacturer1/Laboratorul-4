import '../../domain/entities/user_entity.dart';

class UserModel{
  final String name;
  final String profileImage;
  final String greeting;

  UserModel({
    required this.name,
    required this.profileImage,
    required this.greeting,
});
  factory UserModel.fromJson(Map<String,dynamic> json){
    return UserModel(
      name: json['name'] ?? '',
      profileImage: json['profile_image'] ?? '',
      greeting: json['greeting'] ?? '',
    );
  }
  UserEntity toEntity() {
    return UserEntity(
      name: name,
      profileImage: profileImage,
      greeting: greeting,
    );
  }
}