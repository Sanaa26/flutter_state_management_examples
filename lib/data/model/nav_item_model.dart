import '../../domain/entities/nav_item.dart';

class NavItemModel extends NavItem {
  const NavItemModel({
    required super.destination,
    required super.title,
    required super.route,
    required super.badge,
  });

  factory NavItemModel.fromJson(Map<String, dynamic> json) {
    return NavItemModel(
      destination: NavDestination.values.firstWhere(
        (e) => e.name == json['destination'],
        orElse: () => NavDestination.dashboard,
      ),
      title: json['title'] ?? '',
      route: json['route'] ?? '',
      badge: json['badge'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'destination': destination.name,
      'title': title,
      'route': route,
      'badge': badge,
    };
  }
}
