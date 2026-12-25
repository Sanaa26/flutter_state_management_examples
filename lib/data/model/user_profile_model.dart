import '../../domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.name,
    required super.email,
    required super.phone,
    required super.bio,
    required super.location,
    required super.quotesSaved,
    required super.patternsCount,
    required super.favoritesCount,
    required super.notificationsEnabled,
    required super.darkModeEnabled,
    required super.selectedPattern,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      bio: json['bio'] ?? '',
      location: json['location'] ?? '',
      quotesSaved: json['quotesSaved'] ?? 0,
      patternsCount: json['patternsCount'] ?? 0,
      favoritesCount: json['favoritesCount'] ?? 0,
      notificationsEnabled: json['notificationsEnabled'] ?? true,
      darkModeEnabled: json['darkModeEnabled'] ?? false,
      selectedPattern: json['selectedPattern'] ?? 'BLoC',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'bio': bio,
      'location': location,
      'quotesSaved': quotesSaved,
      'patternsCount': patternsCount,
      'favoritesCount': favoritesCount,
      'notificationsEnabled': notificationsEnabled,
      'darkModeEnabled': darkModeEnabled,
      'selectedPattern': selectedPattern,
    };
  }

  factory UserProfileModel.fromEntity(UserProfile entity) {
    return UserProfileModel(
      name: entity.name,
      email: entity.email,
      phone: entity.phone,
      bio: entity.bio,
      location: entity.location,
      quotesSaved: entity.quotesSaved,
      patternsCount: entity.patternsCount,
      favoritesCount: entity.favoritesCount,
      notificationsEnabled: entity.notificationsEnabled,
      darkModeEnabled: entity.darkModeEnabled,
      selectedPattern: entity.selectedPattern,
    );
  }
}
