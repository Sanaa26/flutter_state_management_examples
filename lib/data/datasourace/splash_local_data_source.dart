import '../model/app_init_status_model.dart';

class SplashLocalDataSource {
  Future<AppInitStatusModel> getInitStatus() async {
    await Future.delayed(const Duration(milliseconds: 1500));
    return const AppInitStatusModel(
      isInitialized: true,
      appVersion: '1.0.0',
      activePattern: 'BLoC Pattern Engine',
    );
  }
}
