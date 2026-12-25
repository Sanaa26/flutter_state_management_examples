import '../entities/app_init_status.dart';
import '../repositories/splash_repository.dart';

class CheckAppInitStatus {
  final SplashRepository repository;

  CheckAppInitStatus(this.repository);

  Future<AppInitStatus> call() async {
    return await repository.checkInitStatus();
  }
}
