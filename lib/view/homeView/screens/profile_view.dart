import 'package:flutter/material.dart';

import '../../../Theme/color_theme.dart';
import '../widgets/post_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: cs.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [cs.primary, ColorTheme.backgroundDark],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Stack(
                  children: [
                    // Decorative
                    Positioned(
                      right: -60,
                      top: -60,
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.07),
                        ),
                      ),
                    ),
                    Positioned(
                      left: -40,
                      bottom: -40,
                      child: Container(
                        width: 160,
                        height: 160,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.05),
                        ),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 40),
                          Container(
                            width: 88,
                            height: 88,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.2),
                              border: Border.all(color: Colors.white, width: 3),
                            ),
                            child: const Center(
                              child: Text('JA',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 30)),
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text('Jide Adeyemi',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 22)),
                          const SizedBox(height: 4),
                          Text('Lagos, Nigeria · Joined 2024',
                              style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                  fontSize: 13)),
                          const SizedBox(height: 14),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _StatBadge(label: 'Following', value: '12'),
                              Container(
                                  width: 1,
                                  height: 28,
                                  color: Colors.white.withOpacity(0.25),
                                  margin: const EdgeInsets.symmetric(horizontal: 16)),
                              _StatBadge(label: 'Saved Posts', value: '47'),
                              Container(
                                  width: 1,
                                  height: 28,
                                  color: Colors.white.withOpacity(0.25),
                                  margin: const EdgeInsets.symmetric(horizontal: 16)),
                              _StatBadge(label: 'Consultations', value: '8'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionTitle('Health Overview', cs),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _HealthMetric(
                          icon: Icons.favorite_rounded,
                          label: 'Heart Rate',
                          value: '72 bpm',
                          color: Colors.red,
                          isDark: isDark),
                      const SizedBox(width: 12),
                      _HealthMetric(
                          icon: Icons.water_drop_rounded,
                          label: 'Blood Pressure',
                          value: '120/80',
                          color: Colors.blue,
                          isDark: isDark),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _HealthMetric(
                          icon: Icons.directions_walk_rounded,
                          label: 'Steps Today',
                          value: '6,234',
                          color: Colors.green,
                          isDark: isDark),
                      const SizedBox(width: 12),
                      _HealthMetric(
                          icon: Icons.local_fire_department_rounded,
                          label: 'Calories',
                          value: '1,842 kcal',
                          color: Colors.orange,
                          isDark: isDark),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SectionTitle('My Professionals', cs),
                  const SizedBox(height: 12),
                  // ...kChats.map((c) => MinimalChatTile(chat: c, cs: cs, isDark: isDark)),
                  const SizedBox(height: 24),
                  SectionTitle('Settings', cs),
                  const SizedBox(height: 8),
                  _SettingsTile(
                      icon: Icons.notifications_outlined,
                      label: 'Notifications',
                      cs: cs,
                      isDark: isDark),
                  _SettingsTile(
                      icon: Icons.lock_outline_rounded,
                      label: 'Privacy & Security',
                      cs: cs,
                      isDark: isDark),
                  _SettingsTile(
                      icon: Icons.help_outline_rounded,
                      label: 'Help & Support',
                      cs: cs,
                      isDark: isDark),
                  _SettingsTile(
                      icon: Icons.logout_rounded,
                      label: 'Sign Out',
                      cs: cs,
                      isDark: isDark,
                      isDestructive: true),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String label, value;
  const _StatBadge({required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(value,
          style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 18)),
      Text(label,
          style: TextStyle(
              color: Colors.white.withOpacity(0.65), fontSize: 11)),
    ],
  );
}

class _HealthMetric extends StatelessWidget {
  final IconData icon;
  final String label, value;
  final Color color;
  final bool isDark;
  const _HealthMetric(
      {required this.icon,
        required this.label,
        required this.value,
        required this.color,
        required this.isDark});

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F2137) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: color.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        fontSize: 10,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.5))),
                Text(value,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class MinimalChatTile extends StatelessWidget {
  final Map<String, dynamic> chat;
  final ColorScheme cs;
  final bool isDark;
  const MinimalChatTile(
      {required this.chat, required this.cs, required this.isDark});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: isDark ? const Color(0xFF0F2137) : Colors.white,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      children: [
        Avatar(
            text: chat['avatar'] as String,
            color: chat['avatarColor'] as Color,
            size: 40),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(chat['name'] as String,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 14)),
              Text(chat['specialty'] as String,
                  style: TextStyle(
                      fontSize: 12, color: cs.onSurface.withOpacity(0.5))),
            ],
          ),
        ),
        Icon(Icons.arrow_forward_ios_rounded,
            size: 14, color: cs.onSurface.withOpacity(0.3)),
      ],
    ),
  );
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final ColorScheme cs;
  final bool isDark;
  final bool isDestructive;
  const _SettingsTile(
      {required this.icon,
        required this.label,
        required this.cs,
        required this.isDark,
        this.isDestructive = false});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    decoration: BoxDecoration(
      color: isDark ? const Color(0xFF0F2137) : Colors.white,
      borderRadius: BorderRadius.circular(14),
    ),
    child: ListTile(
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: isDestructive
              ? Colors.red.withOpacity(0.1)
              : cs.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon,
            color: isDestructive ? Colors.red : cs.primary, size: 20),
      ),
      title: Text(label,
          style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: isDestructive ? Colors.red : cs.onSurface)),
      trailing: isDestructive
          ? null
          : Icon(Icons.arrow_forward_ios_rounded,
          size: 14, color: cs.onSurface.withOpacity(0.3)),
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
  );
}

