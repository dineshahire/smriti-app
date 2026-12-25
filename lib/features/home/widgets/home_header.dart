import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/sheets.dart';
import '../../../data/app_store.dart';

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
              Text(
                '${_greeting()}, ${store.userName}',
                style: AppText.heading(20),
              ),
              Text(message, style: AppText.body(color: AppColors.softText)),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Notifications',
          constraints: const BoxConstraints.tightFor(width: 48, height: 48),
          style: IconButton.styleFrom(backgroundColor: AppColors.white),
          onPressed: () => showNotifications(context),
          icon: Badge(
            isLabelVisible: store.inbox.isNotEmpty,
            smallSize: 7,
            backgroundColor: AppColors.terracotta,
            child: const Icon(LucideIcons.bell, size: 18, color: AppColors.text),
          ),
        ),
        const SizedBox(width: 4),
        InkWell(
          customBorder: const CircleBorder(),
          onTap: () => context.push('/settings'),
          child: ClipOval(
            child: Image.asset(
              'assets/images/avatar_dinesh.png',
              width: 48,
              height: 48,
              semanticLabel: 'Settings',
            ),
          ),
        ),
      ],
    );
  }
}

String _greeting() {
  final hour = DateTime.now().hour;
  if (hour < 12) return 'Good morning';
  return hour < 17 ? 'Good afternoon' : 'Good evening';
}
