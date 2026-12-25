import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/coming_soon.dart';
import '../../../core/widgets/icon_badge.dart';
import 'section_header.dart';

class IdeasSection extends StatelessWidget {
  const IdeasSection({super.key});

  static const _ideas = [
    (LucideIcons.music, 'A song from her wedding years'),
    (LucideIcons.image, 'A photo from a festival'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader('Ideas to add next'),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, (icon, title)) in _ideas.indexed) ...[
                  if (i > 0) const SizedBox(width: 13),
                  SizedBox(
                    width: 203,
                    child: AppCard(
                      radius: 22,
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              IconBadge(icon),
                              const Spacer(),
                              OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  minimumSize: const Size(66, 34),
                                  tapTargetSize: MaterialTapTargetSize.padded,
                                  side: const BorderSide(color: AppColors.sage),
                                  shape: const StadiumBorder(),
                                ),
                                onPressed: () =>
                                    showComingSoon(context, 'Adding memories'),
                                child: Text(
                                  'Add',
                                  style: AppText.body(
                                    weight: FontWeight.w600,
                                    color: AppColors.sage,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            title,
                            style: AppText.body(weight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
