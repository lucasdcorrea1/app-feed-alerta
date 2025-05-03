import 'package:flutter/material.dart';
import 'package:fluid_bottom_nav_bar/fluid_bottom_nav_bar.dart';

class AppNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChange;

  const AppNavigationBar({
    Key? key,
    required this.selectedIndex,
    required this.onChange,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;

    return FluidNavBar(
      defaultIndex: selectedIndex,
      onChange: onChange,
      icons: [
        FluidNavBarIcon(
          icon: Icons.rss_feed,
          backgroundColor: selectedIndex == 0 ? c.primary : Colors.transparent,
          extras: {'index': 0},
        ),
        FluidNavBarIcon(
          icon: Icons.trending_up,
          backgroundColor: selectedIndex == 1 ? c.primary : Colors.transparent,
          extras: {'index': 1},
        ),
        FluidNavBarIcon(
          icon: Icons.summarize,
          backgroundColor: selectedIndex == 2 ? c.primary : Colors.transparent,
          extras: {'index': 2},
        ),
        FluidNavBarIcon(
          icon: Icons.admin_panel_settings,
          backgroundColor: selectedIndex == 3 ? c.primary : Colors.transparent,
          extras: {'index': 3},
        ),
      ],
      style: FluidNavBarStyle(
        barBackgroundColor: c.surface.withOpacity(0.8),
        iconUnselectedForegroundColor: Colors.white60,
        iconSelectedForegroundColor: Colors.white,
      ),
      scaleFactor: 1.2,
    );
  }
}
