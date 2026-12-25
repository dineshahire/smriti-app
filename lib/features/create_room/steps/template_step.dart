import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/room_image.dart';
import '../room_draft.dart';
import 'step_title.dart';

class TemplateStep extends StatelessWidget {
  const TemplateStep({super.key, required this.draft, required this.onChanged});

  final RoomDraft draft;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const StepTitle(
          title: 'Start from a template',
          subtitle: 'Choose the closest one. You can add her things later.',
        ),
        for (final (name, image) in roomTemplates) ...[
          AppCard(
            onTap: () {
              draft.template = image;
              onChanged();
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                RoomImage(image, height: 130),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: AppText.body(weight: FontWeight.w600),
                        ),
                      ),
                      if (draft.template == image)
                        const Icon(
                          LucideIcons.circleCheck,
                          color: AppColors.forest,
                          semanticLabel: 'Selected',
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
