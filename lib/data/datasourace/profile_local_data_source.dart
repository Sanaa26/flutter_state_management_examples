import '../model/user_profile_model.dart';

class ProfileLocalDataSource {
  UserProfileModel _cachedProfile = const UserProfileModel(
    name: 'Sana',
    email: 'sana@example.com',
    phone: '+91 9876543210',
    bio: 'Flutter & Mobile Architecture Enthusiast 🚀',
    location: 'Mumbai, India',
    quotesSaved: 42,
    patternsCount: 6,
    favoritesCount: 128,
    notificationsEnabled: true,
    darkModeEnabled: false,
    selectedPattern: 'BLoC',
  );

  Future<UserProfileModel> getProfile() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _cachedProfile;
  }

  Future<void> saveProfile(UserProfileModel profile) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _cachedProfile = profile;
  }
}
