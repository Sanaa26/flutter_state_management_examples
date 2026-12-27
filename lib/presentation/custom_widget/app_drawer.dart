import 'package:flutter/material.dart';

import '../../core/utils/app_routes.dart';
import '../../data/datasourace/navigation_local_data_source.dart';
import '../../data/repositories/navigation_repository_impl.dart';
import '../../domain/entities/nav_item.dart';
import '../../domain/usecase/get_nav_items.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  IconData _getIconForDestination(NavDestination destination) {
    switch (destination) {
      case NavDestination.dashboard:
        return Icons.dashboard_rounded;
      case NavDestination.posts:
        return Icons.dynamic_feed_rounded;
      case NavDestination.profile:
        return Icons.person_rounded;
      case NavDestination.settings:
        return Icons.settings_rounded;
      case NavDestination.feedback:
        return Icons.feedback_rounded;
      case NavDestination.contactUs:
        return Icons.contact_support_rounded;
      case NavDestination.aboutUs:
        return Icons.info_rounded;
    }
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.logout_rounded, color: Colors.redAccent),
            SizedBox(width: 8),
            Text('Log Out'),
          ],
        ),
        content: const Text('Are you sure you want to log out of your account?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.login,
                (route) => false,
              );
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localDataSource = NavigationLocalDataSource();
    final repository = NavigationRepositoryImpl(localDataSource: localDataSource);
    final getNavItems = GetNavItems(repository);

    return Drawer(
      child: Column(
        children: [
          // Header Banner
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.colorScheme.primary,
                  theme.colorScheme.tertiary,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            currentAccountPicture: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const CircleAvatar(
                backgroundColor: Colors.deepPurple,
                child: Icon(
                  Icons.person_rounded,
                  size: 40,
                  color: Colors.white,
                ),
              ),
            ),
            accountName: const Text(
              'Sana',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            accountEmail: const Text('sana@example.com'),
          ),

          // Menu Navigation Destinations
          Expanded(
            child: FutureBuilder<List<NavItem>>(
              future: getNavItems(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final items = snapshot.data!;

                return ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    ...items.map((item) {
                      return ListTile(
                        leading: Icon(_getIconForDestination(item.destination)),
                        title: Text(item.title),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            item.badge,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                        onTap: () {
                          Navigator.pop(context);
                          if (item.destination == NavDestination.dashboard) {
                            Navigator.pushReplacementNamed(context, item.route);
                          } else {
                            Navigator.pushNamed(context, item.route);
                          }
                        },
                      );
                    }),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.logout_rounded, color: Colors.redAccent),
                      title: const Text(
                        'Log Out',
                        style: TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        _showLogoutDialog(context);
                      },
                    ),
                  ],
                );
              },
            ),
          ),

          // App Footer
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'State Management Lab v1.0.0',
              style: TextStyle(
                fontSize: 12,
                color: theme.colorScheme.outline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
