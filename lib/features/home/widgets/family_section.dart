import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/coming_soon.dart';
import '../../../data/models/home_data.dart';
import 'section_header.dart';

class FamilySection extends StatelessWidget {
  const FamilySection({super.key, required this.memories});

  final List<FamilyMemory> memories;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader('From the family', seeAll: true),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              for (final (i, memory) in memories.indexed) ...[
                if (i > 0) const Divider(height: 1, color: AppColors.border),
                _FamilyRow(memory),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _FamilyRow extends StatelessWidget {
  const _FamilyRow(this.memory);

  final FamilyMemory memory;

  @override
  Widget build(BuildContext context) {
    final soft = AppText.body(size: 14, color: AppColors.softText);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          ClipOval(
            child: Image.asset(
              memory.avatar,
              width: 40,
              height: 40,
              excludeFromSemantics: true,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  memory.from,
                  style: AppText.body(weight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      switch (memory.kind) {
                        MemoryKind.photo => LucideIcons.image,
                        MemoryKind.song => LucideIcons.music,
                        MemoryKind.voice => LucideIcons.mic,
                      },
                      size: 14,
                      color: AppColors.softText,
                    ),
                    const SizedBox(width: 4),
                    Flexible(child: Text(memory.detail, style: soft)),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(memory.when, style: soft),
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.mist,
                  minimumSize: const Size(80, 32),
                  tapTargetSize: MaterialTapTargetSize.padded,
                  shape: const StadiumBorder(),
                ),
                onPressed: () => showComingSoon(context, 'Reviewing'),
                child: Text(
                  'Review',
                  style: AppText.body(
                    weight: FontWeight.w600,
                    color: AppColors.forest,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
