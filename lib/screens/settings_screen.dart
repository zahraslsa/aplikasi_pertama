import 'package:flutter/material.dart';

import '../data/codify_settings.dart';
import '../theme/app_colors.dart';
import '../widgets/codify_card_surface.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = CodifySettingsController.instance;

    return AnimatedBuilder(
      animation: settings,
      builder: (context, _) {
        final darkMode = settings.themeMode == ThemeMode.dark;

        return Scaffold(
          appBar: AppBar(title: Text('Pengaturan')),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              CodifyCardSurface(
                silhouette: CodifyCardSilhouette.speechBubble,
                color: AppColors.softTint(AppColors.dustyBlue, opacity: 0.2),
                borderColor: AppColors.dustyBlue.withValues(alpha: 0.32),
                padding: const EdgeInsets.all(18),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.tune_rounded, color: AppColors.primary),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Atur pengalaman belajarmu',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Pilihan ini disimpan di perangkat dan tetap bisa diubah kapan saja.',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              _SettingTile(
                icon: darkMode
                    ? Icons.dark_mode_rounded
                    : Icons.light_mode_rounded,
                title: 'Mode gelap',
                subtitle: darkMode
                    ? 'Tampilan gelap sedang digunakan.'
                    : 'Gunakan tampilan terang CODIFY.',
                value: darkMode,
                onChanged: (value) async {
                  try {
                    await settings.setDarkMode(value);
                  } catch (error) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Tema gagal disimpan: $error')),
                    );
                  }
                },
              ),
              SizedBox(height: 12),
              _SettingTile(
                icon: Icons.volume_up_rounded,
                title: 'Efek suara',
                subtitle: settings.soundEffectsEnabled
                    ? 'Bunyi klik singkat memberi respons saat menekan tombol dan memilih jawaban.'
                    : 'Efek suara dimatikan.',
                value: settings.soundEffectsEnabled,
                onChanged: (value) async {
                  try {
                    await settings.setSoundEffectsEnabled(value);
                  } catch (error) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Efek suara gagal disimpan: $error'),
                      ),
                    );
                  }
                },
              ),
              SizedBox(height: 14),
              Text(
                'CODIFY menyimpan progres dan pengaturan secara lokal. Video pembelajaran dibuka di YouTube dan memerlukan koneksi internet.',
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: AppColors.textSecondary, height: 1.5),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SwitchListTile.adaptive(
        key: ValueKey('setting-$title'),
        secondary: Icon(icon, color: AppColors.primary),
        title: Text(title),
        subtitle: Text(subtitle),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
