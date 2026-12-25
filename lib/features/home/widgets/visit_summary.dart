import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/sheets.dart';
import '../../../core/widgets/icon_badge.dart';
import '../../../data/app_store.dart';

/// Last visit on top, two shortcuts below.
class VisitSummary extends StatelessWidget {
  // ignore: prefer_const_constructors_in_immutables
  VisitSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final visit = store.visits.firstOrNull;
    final inbox = store.inbox;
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
          onTap: () => _history(context),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      visit == null
                          ? 'No visits yet'
                          : 'Last visit · ${dayName(visit.date)}, ${visit.minutes} min',
                      style: AppText.body(size: 14, color: AppColors.white),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      visit == null
                          ? 'Start one when you’re ready'
                          : 'Mom was ${visit.feeling.toLowerCase()}',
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
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _Shortcut(
                  onTap: () => addMemory(context),
                  icon: LucideIcons.sparkles,
                  iconColor: AppColors.terracotta,
                  iconBackground: Color(0xFFF8EAE4),
                  title: 'Add a memory',
                  subtitle: 'Photo, song or voice',
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _Shortcut(
                  onTap: () => inbox.isEmpty
                      ? showMessage(context, 'No new memories yet.')
                      : reviewFamily(context, inbox.first),
                  icon: LucideIcons.image,
                  title: inbox.length == 1
                      ? '1 new memory'
                      : '${inbox.length} new memories',
                  subtitle: inbox.isEmpty ? 'All caught up' : 'From ${inbox.first.from}',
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
    required this.onTap,
    this.iconColor = AppColors.forest,
    this.iconBackground = AppColors.mist,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color iconColor;
  final Color iconBackground;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      onTap: onTap,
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

String dayName(DateTime date) {
  final now = DateTime.now();
  final days = DateTime(now.year, now.month, now.day)
      .difference(DateTime(date.year, date.month, date.day))
      .inDays;
  if (days <= 0) return 'Today';
  if (days == 1) return 'Yesterday';
  return '$days days ago';
}

void _history(BuildContext context) {
  showAppSheet<void>(
    context,
    title: 'Visits',
    children: (_) => [
      if (store.visits.isEmpty) const Text('No visits yet.'),
      for (final visit in store.visits)
        SheetTile(
          icon: LucideIcons.calendar,
          title: store.room(visit.roomId)?.name ?? 'A room you removed',
          subtitle:
              '${dayName(visit.date)} · ${visit.minutes} min · ${visit.feeling}'
              '${visit.note.isEmpty ? '' : '\n${visit.note}'}',
        ),
    ],
  );
}
