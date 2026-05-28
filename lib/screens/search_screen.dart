import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'home_screen.dart';
import 'student_dashboard_screen.dart';
import 'profile_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Search',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontWeight: FontWeight.bold,
            color: AppColors.primaryContainer,
          ),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          children: [
            Container(
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  SizedBox(width: 20),
                  Icon(Icons.search, color: AppColors.outline),
                  SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText: 'Search by title, author, or ISBN...',
                        hintStyle: TextStyle(color: AppColors.outline.withAlpha(153)),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 48),
            Icon(
              Icons.search_off,
              size: 64,
              color: AppColors.outline,
            ),
            SizedBox(height: 16),
            Text(
              'Enter a search term to find books, authors, or categories.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.onSurfaceVariant,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavbar(context),
    );
  }

  Widget _buildBottomNavbar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface.withAlpha(204),
        border: Border(top: BorderSide(color: AppColors.primaryContainer.withAlpha(12))),
      ),
      child: BottomNavigationBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
          } else if (index == 2) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => StudentDashboardScreen()));
          } else if (index == 3) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
          }
        },
        selectedItemColor: AppColors.primaryContainer,
        unselectedItemColor: AppColors.primaryContainer.withAlpha(128),
        selectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
        unselectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
        currentIndex: 1,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'HOME'),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.search, color: AppColors.surface),
            ),
            label: 'SEARCH',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'DASHBOARD'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'PROFILE'),
        ],
      ),
    );
  }
}
