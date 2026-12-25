import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String name;
  final String email;
  final String phone;
  final String bio;
  final String location;
  final int quotesSaved;
  final int patternsCount;
  final int favoritesCount;
  final bool notificationsEnabled;
  final bool darkModeEnabled;
  final String selectedPattern;

  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.bio,
    required this.location,
    required this.quotesSaved,
    required this.patternsCount,
    required this.favoritesCount,
    required this.notificationsEnabled,
    required this.darkModeEnabled,
    required this.selectedPattern,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    String? bio,
    String? location,
    int? quotesSaved,
    int? patternsCount,
    int? favoritesCount,
    bool? notificationsEnabled,
    bool? darkModeEnabled,
    String? selectedPattern,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      bio: bio ?? this.bio,
      location: location ?? this.location,
      quotesSaved: quotesSaved ?? this.quotesSaved,
      patternsCount: patternsCount ?? this.patternsCount,
      favoritesCount: favoritesCount ?? this.favoritesCount,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
      selectedPattern: selectedPattern ?? this.selectedPattern,
    );
  }

  @override
  List<Object?> get props => [
        name,
        email,
        phone,
        bio,
        location,
        quotesSaved,
        patternsCount,
        favoritesCount,
        notificationsEnabled,
        darkModeEnabled,
        selectedPattern,
      ];
}
