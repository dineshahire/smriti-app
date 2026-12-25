import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/coming_soon.dart';

class SupportCard extends StatelessWidget {
  const SupportCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: AppColors.mist,
      shadows: const [],
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            LucideIcons.heart,
            size: 24,
            color: AppColors.terracotta,
          ),
          const SizedBox(height: 12),
          Text(
            'You’re doing something beautiful for Mom. '
            'Take a slow breath before each visit.',
            style: AppText.body(),
          ),
          const SizedBox(height: 10),
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: AppColors.white,
              minimumSize: const Size(48, 36),
              tapTargetSize: MaterialTapTargetSize.padded,
              shape: const StadiumBorder(),
            ),
            onPressed: () => showComingSoon(context, 'Caregiver tips'),
            child: Text(
              'Caregiver tips',
              style: AppText.body(
                weight: FontWeight.w600,
                color: AppColors.forest,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
