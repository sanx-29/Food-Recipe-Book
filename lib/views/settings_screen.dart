import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '../stores/recipe_store.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RecipeStore>(
      builder: (context, store, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(store),
                const SizedBox(height: 32),
                _buildSettingsList(store),
                const Spacer(),
                _buildLogoutButton(store),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(RecipeStore store) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Settings',
          style: AppTheme.heading2.copyWith(
            color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Customize your cooking experience',
          style: AppTheme.bodyMedium.copyWith(
            color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsList(RecipeStore store) {
    return Column(
      children: [
        _buildProfileSection(store),
        const SizedBox(height: 24),
        _buildAppearanceSection(store),
        const SizedBox(height: 24),
        _buildNotificationsSection(store),
        const SizedBox(height: 24),
        _buildDataSection(store),
        const SizedBox(height: 24),
        _buildAboutSection(store),
      ],
    );
  }

  Widget _buildProfileSection(RecipeStore store) {
    return _buildSection(
      title: 'Profile',
      children: [
        _buildProfileCard(store),
      ],
    );
  }

  Widget _buildProfileCard(RecipeStore store) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: store.isDarkMode ? AppTheme.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: store.isDarkMode 
              ? AppTheme.darkHighlight.withOpacity(0.2)
              : AppTheme.primaryColor.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
              ),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Icon(
              Icons.person,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  store.currentUser?.name ?? 'Chef',
                  style: AppTheme.heading3.copyWith(
                    color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  store.currentUser?.email ?? 'chef@cookease.com',
                  style: AppTheme.bodyMedium.copyWith(
                    color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.edit,
            color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
          ),
        ],
      ),
    );
  }

  Widget _buildAppearanceSection(RecipeStore store) {
    return _buildSection(
      title: 'Appearance',
      children: [
        _buildSettingTile(
          icon: Icons.dark_mode,
          title: 'Dark Mode',
          subtitle: 'Switch between light and dark themes',
          trailing: Observer(
            builder: (context) {
              return Switch(
                value: store.isDarkMode,
                onChanged: (value) => store.toggleTheme(),
                activeColor: AppTheme.primaryColor,
              );
            },
          ),
          onTap: () => store.toggleTheme(),
        ),
      ],
    );
  }

  Widget _buildNotificationsSection(RecipeStore store) {
    return _buildSection(
      title: 'Notifications',
      children: [
        _buildSettingTile(
          icon: Icons.notifications,
          title: 'Push Notifications',
          subtitle: 'Receive cooking reminders and updates',
          trailing: Switch(
            value: true,
            onChanged: (value) {
              // Handle notification toggle
            },
            activeColor: AppTheme.primaryColor,
          ),
          onTap: () {
            // Handle notification settings
          },
        ),
        _buildSettingTile(
          icon: Icons.schedule,
          title: 'Daily Reminders',
          subtitle: 'Get daily recipe suggestions',
          trailing: Switch(
            value: true,
            onChanged: (value) {
              // Handle daily reminder toggle
            },
            activeColor: AppTheme.primaryColor,
          ),
          onTap: () {
            // Handle daily reminder settings
          },
        ),
      ],
    );
  }

  Widget _buildDataSection(RecipeStore store) {
    return _buildSection(
      title: 'Data & Storage',
      children: [
        _buildSettingTile(
          icon: Icons.storage,
          title: 'Clear Cache',
          subtitle: 'Free up storage space',
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () => _showClearCacheDialog(store),
        ),
        _buildSettingTile(
          icon: Icons.download,
          title: 'Export Data',
          subtitle: 'Download your recipes and favorites',
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            // Handle export data
          },
        ),
      ],
    );
  }

  Widget _buildAboutSection(RecipeStore store) {
    return _buildSection(
      title: 'About',
      children: [
        _buildSettingTile(
          icon: Icons.info,
          title: 'App Version',
          subtitle: '1.0.0',
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            // Handle version info
          },
        ),
        _buildSettingTile(
          icon: Icons.help,
          title: 'Help & Support',
          subtitle: 'Get help and contact support',
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            // Handle help
          },
        ),
        _buildSettingTile(
          icon: Icons.privacy_tip,
          title: 'Privacy Policy',
          subtitle: 'Learn how we protect your data',
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            // Handle privacy policy
          },
        ),
      ],
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTheme.heading3.copyWith(
            color: AppTheme.textPrimary,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    required VoidCallback onTap,
  }) {
    return Consumer<RecipeStore>(
      builder: (context, store, child) {
        return ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: AppTheme.primaryColor,
              size: 20,
            ),
          ),
          title: Text(
            title,
            style: AppTheme.bodyLarge.copyWith(
              color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: AppTheme.bodyMedium.copyWith(
              color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
            ),
          ),
          trailing: trailing,
          onTap: onTap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        );
      },
    );
  }

  Widget _buildLogoutButton(RecipeStore store) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => _showLogoutDialog(store),
        icon: const Icon(Icons.logout),
        label: const Text('Sign Out'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  void _showClearCacheDialog(RecipeStore store) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          'Clear Cache?',
          style: AppTheme.heading3.copyWith(
            color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
          ),
        ),
        content: Text(
          'This will clear all cached data and free up storage space.',
          style: AppTheme.bodyLarge.copyWith(
            color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: AppTheme.bodyMedium.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Handle clear cache
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Cache cleared successfully'),
                  backgroundColor: AppTheme.primaryColor,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(RecipeStore store) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          'Sign Out?',
          style: AppTheme.heading3.copyWith(
            color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
          ),
        ),
        content: Text(
          'Are you sure you want to sign out? You will need to sign in again to access your recipes.',
          style: AppTheme.bodyLarge.copyWith(
            color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: AppTheme.bodyMedium.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await store.logout();
              if (mounted) {
                Navigator.of(context).pushReplacement(
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) => const LoginScreen(),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0.0, 0.3),
                            end: Offset.zero,
                          ).animate(CurvedAnimation(
                            parent: animation,
                            curve: Curves.easeOutCubic,
                          )),
                          child: child,
                        ),
                      );
                    },
                    transitionDuration: const Duration(milliseconds: 800),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}
