import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/coming_soon.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.seeAll = false});

  final String title;
  final bool seeAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppText.heading(22))),
          if (seeAll)
            TextButton(
              style: TextButton.styleFrom(
                minimumSize: const Size(48, 48),
                padding: EdgeInsets.zero,
                alignment: Alignment.centerRight,
              ),
              onPressed: () => showComingSoon(context, title),
              child: Text(
                'See all',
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
