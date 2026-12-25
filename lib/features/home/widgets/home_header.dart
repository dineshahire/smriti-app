import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/coming_soon.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Good evening, Dinesh', style: AppText.heading(20)),
              Text(message, style: AppText.body(color: AppColors.softText)),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Notifications',
          constraints: const BoxConstraints.tightFor(width: 48, height: 48),
          style: IconButton.styleFrom(backgroundColor: AppColors.white),
          onPressed: () => showComingSoon(context, 'Notifications'),
          icon: const Badge(
            smallSize: 7,
            backgroundColor: AppColors.terracotta,
            child: Icon(LucideIcons.bell, size: 18, color: AppColors.text),
          ),
        ),
        const SizedBox(width: 4),
        ClipOval(
          child: Image.asset(
            'assets/images/avatar_dinesh.png',
            width: 48,
            height: 48,
            semanticLabel: 'Your profile photo',
          ),
        ),
      ],
    );
  }
}
