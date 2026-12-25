import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/coming_soon.dart';
import '../../../core/widgets/icon_badge.dart';

/// Last visit on top, two shortcuts below.
class VisitSummary extends StatelessWidget {
  const VisitSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.sage, AppColors.forest],
          ),
          padding: const EdgeInsets.all(20),
          onTap: () => showComingSoon(context, 'Visit history'),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Last visit · Yesterday, 12 min',
                      style: AppText.body(size: 14, color: AppColors.white),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Mom felt right at home',
                      style: AppText.heading(21, color: AppColors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const Icon(LucideIcons.chevronRight, color: AppColors.white),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _Shortcut(
                  icon: LucideIcons.sparkles,
                  iconColor: AppColors.terracotta,
                  iconBackground: Color(0xFFF8EAE4),
                  title: 'Add a memory',
                  subtitle: 'Photo, song or voice',
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: _Shortcut(
                  icon: LucideIcons.image,
                  title: '2 new memories',
                  subtitle: 'From Priya',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Shortcut extends StatelessWidget {
  const _Shortcut({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconColor = AppColors.forest,
    this.iconBackground = AppColors.mist,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final Color iconBackground;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      onTap: () => showComingSoon(context, title),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconBadge(
            icon,
            size: 44,
            color: iconColor,
            background: iconBackground,
          ),
          const SizedBox(height: 14),
          Text(title, style: AppText.body(weight: FontWeight.w600)),
          Text(
            subtitle,
            style: AppText.body(size: 14, color: AppColors.softText),
          ),
        ],
      ),
    );
  }
}
