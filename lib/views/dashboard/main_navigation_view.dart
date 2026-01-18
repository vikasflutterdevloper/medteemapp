import 'package:flutter/material.dart';
import '../../core/custom_widgets/custom_bottom_bar.dart';
import 'dashboard_view.dart';
import 'customers_view.dart';
import 'products_view.dart';
import 'add_view.dart';
import 'settings_view.dart';

class MainNavigationView extends StatefulWidget {
  const MainNavigationView({super.key});

  @override
  State<MainNavigationView> createState() => _MainNavigationViewState();
}

class _MainNavigationViewState extends State<MainNavigationView> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardView(),
    const CustomersView(),
    const AddView(),
    const ProductsView(),
    const SettingsView(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final appTheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: appTheme.background,
      body: Stack(
        children: [
          // Screens
          IndexedStack(index: _selectedIndex, children: _screens),

          // Floating Bottom Navigation
          Align(
            alignment: Alignment.bottomCenter,
            child: CustomBottomBar(
              selectedIndex: _selectedIndex,
              onItemTapped: _onItemTapped,
            ),
          ),
        ],
      ),
    );
  }
}
