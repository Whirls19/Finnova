import 'package:flutter/material.dart';
import '../utils/theme.dart';
import 'tabs/stocks_tab.dart';
import 'tabs/portfolio_tab.dart';
import 'tabs/news_tab.dart';
import 'tabs/calculators_tab.dart';
import 'tabs/profile_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _tabs = [
    const StocksTab(),
    const PortfolioTab(),
    const NewsTab(),
    const CalculatorsTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      body: Column(
        children: [
          // Main content
          Expanded(
            child: _tabs[_currentIndex],
          ),
          
          // Custom bottom navigation bar matching HTML design
          Container(
            decoration: BoxDecoration(
              color: AppTheme.darkBackground,
              border: Border(
                top: BorderSide(
                  color: AppTheme.cardBackground,
                  width: 1,
                ),
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    _buildNavItem(0, Icons.home, 'Home'),
                    _buildNavItem(1, Icons.account_balance_wallet, 'Portfolio'),
                    _buildNavItem(2, Icons.article, 'News'),
                    _buildNavItem(3, Icons.calculate, 'Tools'),
                    _buildNavItem(4, Icons.person, 'Profile'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _currentIndex = index;
          });
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppTheme.primaryBlue : AppTheme.textSecondary,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? AppTheme.primaryBlue : AppTheme.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.015,
              ),
            ),
          ],
        ),
      ),
    );
  }
} 
