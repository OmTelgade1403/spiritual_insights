import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/config/theme_config.dart';
import 'package:spiritual_insights/features/auth/presentation/providers/auth_provider.dart';
import 'package:spiritual_insights/core/routing/app_routes.dart';

class AppDrawer extends ConsumerWidget {
  const AppDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Header
          Container(
            decoration: const BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(20),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 40,
                    color: AppTheme.primaryColor,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  authState.value?.name ?? 'User',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  authState.value?.email ?? 'guest@spiritual.com',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Profile
          ListTile(
            leading: const Icon(Icons.person, color: AppTheme.primaryColor),
            title: const Text('Profile'),
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to profile screen
            },
          ),

          // Daily Tracker
          ListTile(
            leading:
                const Icon(Icons.trending_up, color: AppTheme.primaryColor),
            title: const Text('My Progress'),
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to progress tracker
            },
          ),

          // Favorites
          ListTile(
            leading: const Icon(Icons.favorite, color: AppTheme.primaryColor),
            title: const Text('Favorites'),
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to favorites
            },
          ),

          // Downloads
          ListTile(
            leading: const Icon(Icons.download, color: AppTheme.primaryColor),
            title: const Text('Downloads'),
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to downloads
            },
          ),

          const Divider(),

          // Settings
          ListTile(
            leading: const Icon(Icons.settings, color: AppTheme.primaryColor),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.settings);
            },
          ),

          // Help & Support
          ListTile(
            leading: const Icon(Icons.help, color: AppTheme.primaryColor),
            title: const Text('Help & Support'),
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to support
            },
          ),

          // About
          ListTile(
            leading: const Icon(Icons.info, color: AppTheme.primaryColor),
            title: const Text('About'),
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to about
            },
          ),

          const Divider(),

          // Logout
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () async {
              Navigator.pop(context);
              await ref.read(authStateProvider.notifier).signOut();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, AppRoutes.signIn);
              }
            },
          ),
        ],
      ),
    );
  }
}
