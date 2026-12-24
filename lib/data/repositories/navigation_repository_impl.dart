import '../../domain/entities/nav_item.dart';
import '../../domain/repositories/navigation_repository.dart';
import '../datasourace/navigation_local_data_source.dart';

class NavigationRepositoryImpl implements NavigationRepository {
  final NavigationLocalDataSource localDataSource;

  NavigationRepositoryImpl({required this.localDataSource});

  @override
  Future<List<NavItem>> getNavItems() async {
    return await localDataSource.getNavItems();
  }
}
