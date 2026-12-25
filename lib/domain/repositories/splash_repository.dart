import '../entities/app_init_status.dart';

abstract class SplashRepository {
  Future<AppInitStatus> checkInitStatus();
}
