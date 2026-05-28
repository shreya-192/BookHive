import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'student_dashboard_screen.dart';
import 'login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'edit_profile_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _profileName = 'John Doe';
  String _studentId = '12345678';

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _profileName = prefs.getString('profileName') ?? 'John Doe';
      _studentId = prefs.getString('profileStudentId') ?? '12345678';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Profile',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontWeight: FontWeight.bold,
            color: AppColors.primaryContainer,
          ),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 60,
                backgroundColor: AppColors.surfaceContainerHigh,
                child: Icon(
                  Icons.person,
                  size: 60,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 24),
              Text(
                _profileName,
                style: TextStyle(
                  fontFamily: 'Noto Serif',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.onSurface,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Student ID: $_studentId',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 32),
              _buildProfileOption(context, 'Edit Profile', Icons.edit),
              _buildProfileOption(context, 'Settings', Icons.settings),
              _buildProfileOption(context, 'Help & Support', Icons.help_outline),
              _buildProfileOption(context, 'Logout', Icons.logout, isLogout: true),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavbar(context),
    );
  }

  Widget _buildProfileOption(BuildContext context, String title, IconData icon, {bool isLogout = false}) {
    return GestureDetector(
      onTap: () async {
        if (isLogout) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => LoginScreen()),
            (route) => false,
          );
        } else if (title == 'Edit Profile') {
          final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => EditProfileScreen()));
          if (result == true) {
            _loadProfileData();
          }
        } else if (title == 'Settings') {
          Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsScreen()));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title coming soon!')),
          );
        }
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16),
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, color: isLogout ? AppColors.error : AppColors.primaryContainer),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isLogout ? AppColors.error : AppColors.onSurface,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: isLogout ? AppColors.error : AppColors.outline,
            ),
          ],
        ),
      ),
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
          } else if (index == 1) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SearchScreen()));
          } else if (index == 2) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => StudentDashboardScreen()));
          }
        },
        selectedItemColor: AppColors.primaryContainer,
        unselectedItemColor: AppColors.primaryContainer.withAlpha(128),
        selectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
        unselectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
        currentIndex: 3,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'HOME'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'SEARCH'),
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'DASHBOARD'),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.person, color: AppColors.surface),
            ),
            label: 'PROFILE',
          ),
        ],
      ),
    );
  }
}
