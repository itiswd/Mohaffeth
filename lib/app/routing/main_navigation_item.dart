import 'package:flutter/material.dart';

class MainNavigationItem {
  final String label;
  final IconData icon;
  final Widget screen;

  const MainNavigationItem({
    required this.label,
    required this.icon,
    required this.screen,
  });
}
