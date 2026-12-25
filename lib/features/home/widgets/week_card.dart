import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../data/app_store.dart';
import 'section_header.dart';

class WeekCard extends StatelessWidget {
  // ignore: prefer_const_constructors_in_immutables
  WeekCard({super.key});

  static const _days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    final soft = AppText.body(size: 14, color: AppColors.softText);
    final now = DateTime.now();
    final today = now.weekday - 1;
    final monday = DateTime(now.year, now.month, now.day - today);
    final thisWeek = store.visits.where((v) => !v.date.isBefore(monday));
    final visited = {for (final v in thisWeek) v.date.weekday - 1};
    final count = thisWeek.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader('This week'),
        AppCard(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                label: '$count visits this week',
                excludeSemantics: true,
                child: Row(
                  children: [
                    for (final (i, day) in _days.indexed)
                      Expanded(
                        child: Column(
                          children: [
                            Text(day, style: soft),
                            const SizedBox(height: 8),
                            _DayDot(
                              visited: visited.contains(i),
                              today: i == today,
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 20,
                              child: i == today
                                  ? OverflowBox(
                                      maxWidth: 90,
                                      child: Text('6:30 PM', style: soft),
                                    )
                                  : null,
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                count == 1 ? '1 visit this week' : '$count visits this week',
                style: AppText.body(weight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DayDot extends StatelessWidget {
  const _DayDot({required this.visited, required this.today});

  final bool visited;
  final bool today;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: visited ? AppColors.sage : AppColors.white,
        border: visited
            ? null
            : Border.all(
                color: today ? AppColors.sage : AppColors.border,
                width: 2,
              ),
      ),
      child: visited
          ? const Icon(LucideIcons.check, size: 16, color: AppColors.white)
          : null,
    );
  }
}
