import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/coming_soon.dart';
import '../../../core/widgets/primary_button.dart';

class TodayVisitCard extends StatelessWidget {
  const TodayVisitCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The cut-out image and its label scale together.
          FittedBox(
            child: SizedBox(
              width: 398,
              height: 150,
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/kitchen_hero.png',
                    width: 398,
                    height: 150,
                    semanticLabel: 'The old kitchen in Malad',
                  ),
                  Positioned(
                    left: 16,
                    top: 16,
                    child: Container(
                      width: 135,
                      height: 36,
                      alignment: Alignment.center,
                      decoration: const ShapeDecoration(
                        color: AppColors.cream,
                        shape: StadiumBorder(),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircleAvatar(
                            radius: 3,
                            backgroundColor: AppColors.terracotta,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'TODAY’S VISIT',
                            style: AppText.body(
                              size: 14,
                              weight: FontWeight.w500,
                              color: AppColors.forest,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Old Kitchen, Malad', style: AppText.heading(18)),
                Text(
                  '6:30 PM with Mom',
                  style: AppText.body(color: AppColors.softText),
                ),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: 'Start session',
                  icon: Icons.play_arrow_rounded,
                  onPressed: () => showComingSoon(context, 'The session'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
