import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';

class StepTitle extends StatelessWidget {
  const StepTitle({
    super.key,
    required this.title,
    required this.subtitle,
    this.leading,
  });

  final String title;
  final String subtitle;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 8)],
            Expanded(
              child: Semantics(
                header: true,
                child: Text(title, style: AppText.heading(24)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(subtitle, style: AppText.body(color: AppColors.softText)),
        const SizedBox(height: 20),
      ],
    );
  }
}
