import '../../domain/entities/app_init_status.dart';
import '../../domain/repositories/splash_repository.dart';
import '../datasourace/splash_local_data_source.dart';

class SplashRepositoryImpl implements SplashRepository {
  final SplashLocalDataSource localDataSource;

  SplashRepositoryImpl({required this.localDataSource});

  @override
  Future<AppInitStatus> checkInitStatus() async {
    return await localDataSource.getInitStatus();
  }
}
