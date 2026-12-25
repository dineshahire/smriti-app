import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/coming_soon.dart';
import '../../../core/widgets/icon_badge.dart';

/// Last visit on the left, two shortcuts on the right.
class VisitSummary extends StatelessWidget {
  const VisitSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: AppCard(
              color: AppColors.mist,
              bordered: false,
              padding: const EdgeInsets.all(16),
              onTap: () => showComingSoon(context, 'Visit history'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Last visit',
                          style: AppText.body(
                            size: 14,
                            weight: FontWeight.w600,
                            color: AppColors.forest,
                          ),
                        ),
                      ),
                      const Icon(
                        LucideIcons.chevronRight,
                        size: 16,
                        color: AppColors.softText,
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      'Mom felt right at home',
                      style: AppText.heading(20, color: AppColors.softText),
                    ),
                  ),
                  Text(
                    'Yesterday, 12 min',
                    style: AppText.body(size: 14, color: AppColors.softText),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _Shortcut(
                  icon: LucideIcons.sparkles,
                  iconColor: AppColors.terracotta,
                  iconBackground: Color(0xFFF8EAE4),
                  title: 'Add a memory',
                  subtitle: 'Photo, song or voice',
                ),
                SizedBox(height: 8),
                _Shortcut(
                  icon: LucideIcons.image,
                  title: '2 new memories',
                  subtitle: 'From Priya',
                ),
              ],
            ),
          ),
        ],
      ),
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
      radius: 14,
      padding: const EdgeInsets.fromLTRB(9, 8, 8, 8),
      onTap: () => showComingSoon(context, title),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 60),
        child: Row(
          children: [
            IconBadge(
              icon,
              size: 30,
              color: iconColor,
              background: iconBackground,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: AppText.body(size: 14, weight: FontWeight.w600),
                  ),
                  Text(
                    subtitle,
                    style: AppText.body(size: 14, color: AppColors.softText),
                  ),
                ],
              ),
            ),
            const Icon(
              LucideIcons.chevronRight,
              size: 14,
              color: AppColors.text,
            ),
          ],
        ),
      ),
    );
  }
}
