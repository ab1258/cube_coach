import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../pages/timer_page.dart';
import '../pages/formulas_page.dart';
import '../pages/stats_page.dart';
import '../pages/profile_page.dart';
import '../pages/formula_detail_page.dart';
import '../pages/import_formula_page.dart';
final appRouter = GoRouter(
  initialLocation: '/timer',
  routes: [
    ShellRoute(
      builder: (c, s, child) => ScaffoldWithNav(child: child),
      routes: [
        GoRoute(path: '/timer', builder: (_, __) => TimerPage()),
        GoRoute(path: '/formulas', builder: (_, __) => FormulasPage()),
        GoRoute(path: '/stats', builder: (_, __) => StatsPage()),
        GoRoute(path: '/profile', builder: (_, __) => ProfilePage()),
      ],
    ),
    GoRoute(path: '/formula/:id', builder: (_, s) => FormulaDetailPage(id: s.pathParameters['id']!)),
    GoRoute(path: '/import', builder: (_, __) => ImportFormulaPage()),
  ],
);
class ScaffoldWithNav extends StatelessWidget {
  final Widget child;
  const ScaffoldWithNav({super.key, required this.child});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: child,
    bottomNavigationBar: NavigationBar(
      height: 60,
      backgroundColor: Color(0xFF141420),
      indicatorColor: Color(0xFFFF6B35).withOpacity(0.15),
      selectedIndex: _idx(context),
      onDestinationSelected: (i) => context.go(['/timer','/formulas','/stats','/profile'][i]),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.timer_outlined), selectedIcon: Icon(Icons.timer), label: '计时'),
        NavigationDestination(icon: Icon(Icons.grid_view_outlined), selectedIcon: Icon(Icons.grid_view), label: '公式'),
        NavigationDestination(icon: Icon(Icons.bar_chart_outlined), selectedIcon: Icon(Icons.bar_chart), label: '数据'),
        NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: '我的'),
      ],
    ),
  );
  int _idx(BuildContext c) {
    final p = GoRouterState.of(c).uri.path;
    if (p.startsWith('/formulas')) return 1;
    if (p.startsWith('/stats')) return 2;
    if (p.startsWith('/profile')) return 3;
    return 0;
  }
}
