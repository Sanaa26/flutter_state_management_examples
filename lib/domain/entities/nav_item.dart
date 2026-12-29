enum NavDestination {
  dashboard,
  posts,
  profile,
  settings,
  feedback,
  contactUs,
  aboutUs,
}

class NavItem {
  final NavDestination destination;
  final String title;
  final String route;
  final String badge;

  const NavItem({
    required this.destination,
    required this.title,
    required this.route,
    required this.badge,
  });
}
