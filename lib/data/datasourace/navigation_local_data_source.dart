import '../../core/utils/app_routes.dart';
import '../../domain/entities/nav_item.dart';
import '../model/nav_item_model.dart';

class NavigationLocalDataSource {
  Future<List<NavItemModel>> getNavItems() async {
    return const [
      NavItemModel(
        destination: NavDestination.dashboard,
        title: 'Dashboard',
        route: AppRoutes.dashboard,
        badge: 'Home',
      ),
      NavItemModel(
        destination: NavDestination.posts,
        title: 'Facebook Feed',
        route: AppRoutes.posts,
        badge: 'Posts Feed',
      ),
      NavItemModel(
        destination: NavDestination.profile,
        title: 'Profile',
        route: AppRoutes.profile,
        badge: 'Account',
      ),
      NavItemModel(
        destination: NavDestination.settings,
        title: 'Settings',
        route: AppRoutes.settings,
        badge: 'Preferences',
      ),
      NavItemModel(
        destination: NavDestination.feedback,
        title: 'Feedback',
        route: AppRoutes.feedback,
        badge: 'Support',
      ),
      NavItemModel(
        destination: NavDestination.contactUs,
        title: 'Contact Us',
        route: AppRoutes.contactUs,
        badge: 'Contact',
      ),
      NavItemModel(
        destination: NavDestination.aboutUs,
        title: 'About Us',
        route: AppRoutes.aboutUs,
        badge: 'App Info',
      ),
    ];
  }
}
