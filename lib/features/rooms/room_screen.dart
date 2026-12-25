import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/room_image.dart';
import '../../core/widgets/sheets.dart';
import '../../data/app_store.dart';
import '../preview/preview_3d_screen.dart';
import '../session/prepare_session_screen.dart';

Future<bool> _confirm(BuildContext context, String question) async {
  final yes = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(question),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Keep'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Remove'),
        ),
      ],
    ),
  );
  return yes ?? false;
}

class RoomScreen extends StatelessWidget {
  // ignore: prefer_const_constructors_in_immutables
  RoomScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final room = store.room(id);
    if (room == null) return const Scaffold();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        title: Text(room.name, style: AppText.heading(18)),
        actions: [
          IconButton(
            tooltip: 'Remove room',
            icon: const Icon(LucideIcons.trash2),
            onPressed: () async {
              if (!await _confirm(context, 'Remove ${room.name}?')) return;
              if (!context.mounted) return;
              context.go('/');
              store.deleteRoom(id);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: RoomImage(room.cover, height: 220),
            ),
            const SizedBox(height: 8),
            Text(
              '${room.year} · ${room.builtFrom} · '
              '${room.memories.length} memories placed',
              style: AppText.body(color: AppColors.softText),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
              icon: const Icon(LucideIcons.box),
              label: const Text('Preview in 3D'),
              onPressed: () => Preview3dScreen.open(
                context,
                title: room.name,
                photos: room.photos,
                memories: room.memories,
              ),
            ),
            const SizedBox(height: 8),
            PrimaryButton(
              label: 'Start session',
              icon: Icons.play_arrow_rounded,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => PrepareSessionScreen(roomId: id),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Memories', style: AppText.heading(20)),
            const SizedBox(height: 8),
            if (room.memories.isEmpty)
              Text(
                'Add photos and stories to make it feel like home.',
                style: AppText.body(),
              ),
            for (final memory in room.memories) ...[
              AppCard(
                radius: 18,
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    if (memory.image != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: RoomImage(memory.image!, width: 56, height: 56),
                      )
                    else
                      Icon(memoryIcon(memory.kind), color: AppColors.forest),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(memory.text, style: AppText.body()),
                          Text(
                            'From ${memory.from}',
                            style: AppText.body(
                              size: 14,
                              color: AppColors.softText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Remove memory',
                      icon: const Icon(LucideIcons.x, size: 18),
                      onPressed: () async {
                        if (await _confirm(context, 'Remove this memory?')) {
                          store.deleteMemory(id, memory.id);
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 6),
            PrimaryButton(
              label: 'Add a memory',
              color: AppColors.forest,
              onPressed: () => addMemory(context, roomId: id),
            ),
          ],
        ),
      ),
    );
  }
}
