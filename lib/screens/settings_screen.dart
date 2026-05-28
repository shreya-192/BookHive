import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Settings',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontWeight: FontWeight.bold,
            color: AppColors.primaryContainer,
          ),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.primaryContainer),
      ),
      body: ListView(
        padding: EdgeInsets.all(24),
        children: [
          _buildSectionHeader('NOTIFICATIONS'),
          _buildSwitchTile(
            'Push Notifications',
            'Receive alerts on device',
            Icons.notifications_active_outlined,
            _pushNotifications,
            (val) => setState(() => _pushNotifications = val),
          ),
          _buildSwitchTile(
            'Email Notifications',
            'Receive weekly digests and due date reminders',
            Icons.email_outlined,
            _emailNotifications,
            (val) => setState(() => _emailNotifications = val),
          ),
          SizedBox(height: 32),
          
          _buildSectionHeader('PREFERENCES'),
          _buildSwitchTile(
            'Dark Mode',
            'Switch to dark theme',
            Icons.dark_mode_outlined,
            _darkMode,
            (val) => setState(() => _darkMode = val),
          ),
          SizedBox(height: 32),
          
          _buildSectionHeader('ACCOUNT'),
          _buildActionTile('Change Password', Icons.lock_outline, () {}),
          _buildActionTile('Privacy Policy', Icons.privacy_tip_outlined, () {}),
          _buildActionTile('Terms of Service', Icons.description_outlined, () {}),
          SizedBox(height: 32),
          
          _buildSectionHeader('DANGER ZONE'),
          _buildActionTile('Delete Account', Icons.delete_forever_outlined, () {}, isDestructive: true),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.onSurfaceVariant,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _buildSwitchTile(String title, String subtitle, IconData icon, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.secondary,
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.onSurface),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant),
        ),
        secondary: Icon(icon, color: AppColors.primaryContainer),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  Widget _buildActionTile(String title, IconData icon, VoidCallback onTap, {bool isDestructive = false}) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: onTap,
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isDestructive ? AppColors.error : AppColors.onSurface,
          ),
        ),
        leading: Icon(icon, color: isDestructive ? AppColors.error : AppColors.primaryContainer),
        trailing: Icon(Icons.chevron_right, color: isDestructive ? AppColors.error : AppColors.outline),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
