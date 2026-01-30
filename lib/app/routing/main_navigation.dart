import 'package:flutter/material.dart';
import 'package:mohaffeth/features/dashboard/dashboard_screen.dart';
import 'package:mohaffeth/features/settings/settings_screen.dart';
import 'package:mohaffeth/features/students/presentation/students_screen.dart';
import 'package:mohaffeth/features/tips/presentation/tips_screen.dart';

import 'main_navigation_item.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  late final List<MainNavigationItem> _items = [
    MainNavigationItem(
      label: 'الرئيسية',
      icon: Icons.dashboard,
      screen: const DashboardScreen(),
    ),
    MainNavigationItem(
      label: 'الطلاب',
      icon: Icons.people,
      screen: const StudentsScreen(),
    ),
    MainNavigationItem(
      label: 'نصائح الحفظ',
      icon: Icons.tips_and_updates,
      screen: const TipsScreen(),
    ),
    MainNavigationItem(
      label: 'الإعدادات',
      icon: Icons.settings,
      screen: const SettingsScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _items[_currentIndex].screen,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: _items
            .map(
              (item) => NavigationDestination(
                icon: Icon(item.icon),
                label: item.label,
              ),
            )
            .toList(),
      ),
    );
  }
}
