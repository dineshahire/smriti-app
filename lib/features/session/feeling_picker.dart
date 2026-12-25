import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';

enum Feeling {
  atEase('At ease', LucideIcons.smile, 'Sit close. A familiar voice helps.'),
  unsure('Unsure', LucideIcons.meh, 'Say her name gently and wait with her.'),
  upset(
    'Upset',
    LucideIcons.frown,
    'It’s fine to stop now. Hold her hand.',
  );

  const Feeling(this.label, this.icon, this.advice);

  final String label;
  final IconData icon;
  final String advice;
}

class FeelingPicker extends StatelessWidget {
  const FeelingPicker({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final Feeling selected;
  final ValueChanged<Feeling> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final feeling in Feeling.values) ...[
          if (feeling.index > 0) const SizedBox(width: 12),
          Expanded(
            child: Semantics(
              button: true,
              selected: feeling == selected,
              child: Material(
                color: feeling == selected ? AppColors.mist : AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: feeling == selected
                        ? AppColors.sage
                        : AppColors.border,
                    width: feeling == selected ? 2 : 1,
                  ),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => onChanged(feeling),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Column(
                      children: [
                        Icon(feeling.icon, color: AppColors.forest),
                        const SizedBox(height: 6),
                        Text(
                          feeling.label,
                          style: AppText.body(weight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
