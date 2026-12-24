import '../entities/nav_item.dart';

abstract class NavigationRepository {
  Future<List<NavItem>> getNavItems();
}
