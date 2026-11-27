import 'package:flutter/material.dart';
import 'package:vaddi_pro/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../features/calculator/views/calculator_view.dart';
import '../../features/home/views/home_view.dart';
import 'package:vaddi_pro/ui/features/ledger/views/customer_detail_view.dart';
import 'package:vaddi_pro/ui/features/ledger/views/ledger_detail_view.dart';
import 'package:vaddi_pro/ui/features/ledger/views/ledger_view.dart';
import '../../features/profile/views/profile_view.dart';
import '../../features/reports/views/reports_view.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return _AppShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/calculator',
              builder: (context, state) => const CalculatorView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/ledger',
              builder: (context, state) => const LedgerView(),
              routes: [
                GoRoute(
                  path: 'entry/:id',
                  builder: (context, state) => LedgerDetailView(
                    entryId: state.pathParameters['id']!,
                  ),
                ),
                GoRoute(
                  path: 'customer/:id',
                  builder: (context, state) => CustomerDetailView(
                    customerId: state.pathParameters['id']!,
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/reports',
              builder: (context, state) => const ReportsView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileView(),
            ),
          ],
        ),
      ],
    ),
  ],
);

class _AppShell extends StatelessWidget {
  const _AppShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onSelect(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isWide = MediaQuery.sizeOf(context).width >= 840;

    final destinations = [
      (icon: Icons.home_outlined, active: Icons.home, label: l10n.navHome),
      (
        icon: Icons.calculate_outlined,
        active: Icons.calculate,
        label: l10n.navCalculator,
      ),
      (
        icon: Icons.menu_book_outlined,
        active: Icons.menu_book,
        label: l10n.navLedger,
      ),
      (
        icon: Icons.bar_chart_outlined,
        active: Icons.bar_chart,
        label: l10n.navReports,
      ),
      (
        icon: Icons.person_outline,
        active: Icons.person,
        label: l10n.navProfile,
      ),
    ];

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: _onSelect,
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (final d in destinations)
                  NavigationRailDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.active),
                    label: Text(d.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: navigationShell),
          ],
        ),
      );
    }

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onSelect,
        destinations: [
          for (final d in destinations)
            NavigationDestination(
              icon: Icon(d.icon),
              selectedIcon: Icon(d.active),
              label: d.label,
            ),
        ],
      ),
    );
  }
}
