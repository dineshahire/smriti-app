import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/room_image.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../data/app_store.dart';
import '../../session/prepare_session_screen.dart';

/// The one thing to do today: a large photo with the visit on top of it.
class TodayVisitCard extends StatelessWidget {
  // ignore: prefer_const_constructors_in_immutables
  TodayVisitCard({super.key});

  @override
  Widget build(BuildContext context) {
    final room = store.rooms.first;
    return AppCard(
      radius: 30,
      shadows: AppShadows.raised,
      child: Stack(
        children: [
          Positioned.fill(
            child: RoomImage(room.cover, label: room.name),
          ),
          // Darkens the lower part so white text stays easy to read
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x00000000),
                    Color(0x8015221B),
                    Color(0xF215221B),
                  ],
                  stops: [0.2, 0.55, 1],
                ),
              ),
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 340),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: _Label(),
                  ),
                  const SizedBox(height: 120),
                  Text(
                    room.name,
                    style: AppText.heading(26, color: AppColors.white),
                  ),
                  Text(
                    '6:30 PM with Mom',
                    style: AppText.body(color: AppColors.mist),
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    label: 'Start session',
                    icon: Icons.play_arrow_rounded,
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => PrepareSessionScreen(roomId: room.id),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: const ShapeDecoration(
        color: Color(0xF2FAF6F0),
        shape: StadiumBorder(),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircleAvatar(
            radius: 4,
            backgroundColor: AppColors.terracotta,
          ),
          const SizedBox(width: 8),
          Text(
            'Today’s visit',
            style: AppText.body(
              size: 14,
              weight: FontWeight.w600,
              color: AppColors.forest,
            ),
          ),
        ],
      ),
    );
  }
}
