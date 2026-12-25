import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/sheets.dart';
import '../../../core/widgets/primary_button.dart';

class EmptyHome extends StatelessWidget {
  const EmptyHome({super.key});

  static const _steps = [
    'Build a room from a place she knows',
    'Add photos, songs and voice notes',
    'Visit together with a headset',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          radius: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 397 / 248,
                child: Image.asset(
                  'assets/images/empty_door.png',
                  fit: BoxFit.cover,
                  semanticLabel: 'An open door leading into a warm kitchen',
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Create Mom’s first memory room',
                      style: AppText.body(weight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'It takes about 5 minutes.',
                      style: AppText.body(color: AppColors.softText),
                    ),
                    const SizedBox(height: 16),
                    PrimaryButton(
                      label: 'Continue',
                      onPressed: () => context.push('/create-room'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        Text('How it works', style: AppText.body(weight: FontWeight.w600)),
        const SizedBox(height: 8),
        AppCard(
          child: Column(
            children: [
              for (final (i, step) in _steps.indexed) ...[
                if (i > 0) const Divider(height: 1, color: AppColors.border),
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 56),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: AppColors.mist,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${i + 1}',
                            style: AppText.body(
                              size: 14,
                              weight: FontWeight.w600,
                              color: AppColors.forest,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            step,
                            style: AppText.body(weight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 24),
        Container(
          constraints: const BoxConstraints(minHeight: 52),
          padding: const EdgeInsets.only(left: 16, right: 4),
          decoration: BoxDecoration(
            color: AppColors.mist,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Family can add memories too.',
                  style: AppText.body(color: AppColors.forest),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: () => showMessage(context, 'Inviting family needs an account. Not in this demo.'),
                child: Text(
                  'Invite a relative',
                  style: AppText.body(
                    size: 14,
                    weight: FontWeight.w600,
                    color: AppColors.forest,
                  ).copyWith(decoration: TextDecoration.underline),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
