import "package:flutter/material.dart";
import "package:go_router/go_router.dart";

class HomeShell extends StatelessWidget {
  const HomeShell({super.key, required this.child, required this.location});

  final Widget child;
  final String location;

  static const _destinations = [
    _NavDestination(path: '/', icon: Icons.menu_book_outlined, label: 'Reader'),
    _NavDestination(path: '/search', icon: Icons.search, label: 'Search'),
    _NavDestination(path: '/devotional', icon: Icons.auto_awesome, label: 'Devotional'),
    _NavDestination(path: '/plans', icon: Icons.flag_outlined, label: 'Plans'),
    _NavDestination(path: '/settings', icon: Icons.settings_outlined, label: 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    final currentIndex = _indexForLocation(location);
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex < 0 ? 0 : currentIndex,
        destinations: [
          for (final destination in _destinations)
            NavigationDestination(
              icon: Icon(destination.icon),
              label: destination.label,
            )
        ],
        onDestinationSelected: (index) {
          final target = _destinations[index];
          context.go(target.path);
        },
      ),
    );
  }

  int _indexForLocation(String loc) {
    final path = Uri.parse(loc).path;
    for (var i = 0; i < _destinations.length; i++) {
      if (path == _destinations[i].path) return i;
    }
    return 0;
  }
}

class _NavDestination {
  const _NavDestination({
    required this.path,
    required this.icon,
    required this.label,
  });

  final String path;
  final IconData icon;
  final String label;
}
