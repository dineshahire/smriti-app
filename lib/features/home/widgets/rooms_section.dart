import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/coming_soon.dart';
import '../../../data/models/home_data.dart';
import 'section_header.dart';

class RoomsSection extends StatelessWidget {
  const RoomsSection({super.key, required this.rooms});

  final List<MemoryRoom> rooms;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader('Your Memory Rooms', seeAll: true),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, room) in rooms.take(2).indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: _RoomCard(room)),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard(this.room);

  final MemoryRoom room;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(
            room.image,
            height: 128,
            fit: BoxFit.cover,
            excludeFromSemantics: true,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 10, 14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(room.name, style: AppText.heading(17)),
                      Text(
                        '${room.memoryCount} memories',
                        style: AppText.body(
                          size: 14,
                          color: AppColors.softText,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Visit ${room.name}',
                  constraints: const BoxConstraints.tightFor(
                    width: 48,
                    height: 48,
                  ),
                  style: IconButton.styleFrom(backgroundColor: AppColors.mist),
                  onPressed: () => showComingSoon(context, 'The session'),
                  icon: const Icon(
                    Icons.play_arrow_rounded,
                    color: AppColors.forest,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
