import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/room_image.dart';
import '../../session/prepare_session_screen.dart';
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
        const SectionHeader('Your Memory Rooms', seeAll: '/rooms'),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, room) in rooms.take(2).indexed) ...[
                if (i > 0) const SizedBox(width: 12),
                Expanded(child: _RoomCard(room)),
                if (rooms.length == 1) const Expanded(child: SizedBox()),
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
      onTap: () => context.push('/room/${room.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RoomImage(room.cover, height: 128),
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
                        '${room.memories.length} memories',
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
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => PrepareSessionScreen(roomId: room.id),
                    ),
                  ),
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
