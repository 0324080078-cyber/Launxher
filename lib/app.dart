import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'providers/theme_provider.dart';
import 'screens/home_screen.dart';
import 'screens/installer_screen.dart';
import 'screens/widget_library_screen.dart';
import 'screens/wallpaper_screen.dart';
import 'screens/settings_screen.dart';
import 'theme/app_theme.dart';

class LaunxherApp extends StatelessWidget {
  const LaunxherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return MaterialApp.router(
          title: 'Launxher',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeProvider.themeMode,
          routerConfig: _router,
        );
      },
    );
  }
}

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: '/',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: HomeScreen(),
          ),
        ),
        GoRoute(
          path: '/installer',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: InstallerScreen(),
          ),
        ),
        GoRoute(
          path: '/widgets',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: WidgetLibraryScreen(),
          ),
        ),
        GoRoute(
          path: '/wallpapers',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: WallpaperScreen(),
          ),
        ),
        GoRoute(
          path: '/settings',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: SettingsScreen(),
          ),
        ),
      ],
    ),
  ],
);

class MainShell extends StatefulWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final List<_NavItem> _navItems = const [
    _NavItem(icon: Icons.home_rounded, label: 'Home', path: '/'),
    _NavItem(icon: Icons.download_rounded, label: 'Install', path: '/installer'),
    _NavItem(icon: Icons.widgets_rounded, label: 'Widgets', path: '/widgets'),
    _NavItem(icon: Icons.wallpaper_rounded, label: 'Wallpapers', path: '/wallpapers'),
    _NavItem(icon: Icons.settings_rounded, label: 'Settings', path: '/settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() => _currentIndex = index);
            context.go(_navItems[index].path);
          },
          destinations: _navItems
              .map((item) => NavigationDestination(
                    icon: Icon(item.icon),
                    label: item.label,
                  ))
              .toList(),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  final String path;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.path,
  });
}
