import '../entities/nav_item.dart';
import '../repositories/navigation_repository.dart';

class GetNavItems {
  final NavigationRepository repository;

  GetNavItems(this.repository);

  Future<List<NavItem>> call() async {
    return await repository.getNavItems();
  }
}
