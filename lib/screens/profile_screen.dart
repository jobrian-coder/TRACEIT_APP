// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import 'favorites_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),
      appBar: AppBar(
        title: const Text('My Profile'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // User Info header section
            Container(
              color: Theme.of(context).colorScheme.primary,
              width: double.infinity,
              padding: const EdgeInsets.only(bottom: 32, top: 8),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 46,
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'TraceIt User',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'user@traceit-tickets.com',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Profile Settings list (StubHub style)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader('MY ACTIVITY'),
                  Card(
                    elevation: 0.5,
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(Icons.favorite, color: Colors.red),
                          title: const Text('My Favorites'),
                          trailing: Consumer<FavoritesProvider>(
                            builder: (context, favorites, child) {
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '${favorites.favoriteIds.length}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                              );
                            },
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const FavoritesScreen(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildSectionHeader('ACCOUNT SETTINGS'),
                  Card(
                    elevation: 0.5,
                    child: Column(
                      children: [
                        _buildSettingsTile(
                          context,
                          icon: Icons.credit_card,
                          title: 'Payment Methods',
                          subtitle: 'Manage cards and currency',
                        ),
                        const Divider(height: 1),
                        _buildSettingsTile(
                          context,
                          icon: Icons.location_on_outlined,
                          title: 'Primary Address',
                          subtitle: 'Default delivery location',
                        ),
                        const Divider(height: 1),
                        _buildSettingsTile(
                          context,
                          icon: Icons.settings_outlined,
                          title: 'Preferences',
                          subtitle: 'Notification and language choices',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildSectionHeader('SUPPORT & LEGAL'),
                  Card(
                    elevation: 0.5,
                    child: Column(
                      children: [
                        _buildSettingsTile(
                          context,
                          icon: Icons.help_outline,
                          title: 'Help Center',
                          subtitle: 'Customer service & ticketing issues',
                        ),
                        const Divider(height: 1),
                        _buildSettingsTile(
                          context,
                          icon: Icons.policy_outlined,
                          title: 'TraceIt FanProtect Guarantee',
                          subtitle: 'Read our buyer guarantee terms',
                        ),
                        const Divider(height: 1),
                        _buildSettingsTile(
                          context,
                          icon: Icons.info_outline,
                          title: 'About TraceIt App',
                          subtitle: 'Version 1.0.0 (StubHub Edition)',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, bottom: 8.0, top: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
      onTap: () {
        // Dummy handler for account settings
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$title details are mocked for this demo.'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
    );
  }
}
