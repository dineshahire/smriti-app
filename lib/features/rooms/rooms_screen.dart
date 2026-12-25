import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/bottom_nav.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/room_image.dart';
import '../../data/app_store.dart';

class RoomsScreen extends StatelessWidget {
  // ignore: prefer_const_constructors_in_immutables
  RoomsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNav(current: 1),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Memory Rooms', style: AppText.heading(24)),
            const SizedBox(height: 16),
            if (store.rooms.isEmpty)
              Text('No rooms yet.', style: AppText.body()),
            for (final room in store.rooms) ...[
              AppCard(
                onTap: () => context.push('/room/${room.id}'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    RoomImage(room.cover, height: 160),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(room.name, style: AppText.heading(18)),
                          Text(
                            '${room.year} · ${room.memories.length} memories',
                            style: AppText.body(color: AppColors.softText),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
            PrimaryButton(
              label: 'Create a room',
              color: AppColors.forest,
              onPressed: () => context.push('/create-room'),
            ),
          ],
        ),
      ),
    );
  }
}
