import 'package:flutter/material.dart';

/// Model representing an item in the bottom navigation bar.
///
/// Each item holds the visible label, icon, and the screen to display when
/// selected.
class MainNavigationItem {
  final String label;
  final IconData icon;
  final Widget screen;

  MainNavigationItem({
    required this.label,
    required this.icon,
    required this.screen,
  });
}