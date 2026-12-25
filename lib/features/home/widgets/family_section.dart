import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/sheets.dart';
import '../../../data/models/home_data.dart';
import 'section_header.dart';

class FamilySection extends StatelessWidget {
  const FamilySection({super.key, required this.memories, this.header = true});

  final bool header;

  final List<FamilyMemory> memories;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (header)
          const SectionHeader('From the family', seeAll: '/family'),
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
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.mist,
            child: Text(
              memory.from.characters.first,
              style: AppText.body(
                weight: FontWeight.w600,
                color: AppColors.forest,
              ),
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
                      memoryIcon(memory.kind),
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
                onPressed: () => reviewFamily(context, memory),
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
