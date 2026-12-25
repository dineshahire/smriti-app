import 'dart:math' as math;

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/room_image.dart';
import '../../core/widgets/sheets.dart';
import '../../data/models/home_data.dart';

/// Stands the viewer inside the room: its photos become the walls, and a drag
/// turns around. A 3D-style preview made from photos, not a scanned model.
class Room3dView extends StatefulWidget {
  const Room3dView({super.key, required this.photos, this.memories = const []});

  final List<String> photos;
  final List<Memory> memories;

  @override
  State<Room3dView> createState() => _Room3dViewState();
}

class _Room3dViewState extends State<Room3dView> {
  double _yaw = 0;

  @override
  Widget build(BuildContext context) {
    // At least ten walls keeps the turn smooth; photos repeat to fill them.
    final sides = math.max(10, widget.photos.length);
    final step = 2 * math.pi / sides;

    return LayoutBuilder(
      builder: (context, box) {
        final halfAngle = math.tan(step / 2);
        final radius = box.maxWidth * 0.46 / halfAngle;
        final wallWidth = 2 * radius * halfAngle + 1;

        final walls = <(double, Widget)>[];
        for (var i = 0; i < sides; i++) {
          // The angle from straight ahead, between -180 and 180 degrees.
          var angle = (i * step - _yaw) % (2 * math.pi);
          if (angle > math.pi) angle -= 2 * math.pi;
          // Walls behind the viewer are not drawn.
          if (math.cos(angle) - halfAngle * math.sin(angle.abs()) < 0.12) {
            continue;
          }
          final memory = i < widget.memories.length ? widget.memories[i] : null;
          walls.add((
            math.cos(angle),
            Transform(
              key: ValueKey(i),
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 1 / radius)
                ..translateByDouble(
                  radius * math.sin(angle),
                  0,
                  radius * (math.cos(angle) - 1),
                  1,
                )
                ..rotateY(angle),
              child: OverflowBox(
                // Both limits, as a wall can be narrower than the screen.
                minWidth: wallWidth,
                maxWidth: wallWidth,
                child: SizedBox(
                  width: wallWidth,
                  height: box.maxHeight,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      RoomImage(widget.photos[i % widget.photos.length]),
                      if (memory != null) Center(child: _Pin(memory)),
                    ],
                  ),
                ),
              ),
            ),
          ));
        }
        walls.sort((a, b) => a.$1.compareTo(b.$1));

        return Semantics(
          label: 'Room preview. Drag sideways to look around.',
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragUpdate: (d) =>
                setState(() => _yaw -= d.delta.dx / radius * 1.6),
            child: ClipRect(
              child: ColoredBox(
                color: const Color(0xFF15221B),
                child: Stack(
                  fit: StackFit.expand,
                  children: [for (final wall in walls) wall.$2],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Pin extends StatelessWidget {
  const _Pin(this.memory);

  final Memory memory;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: memory.text,
      style: IconButton.styleFrom(
        backgroundColor: AppColors.terracotta,
        fixedSize: const Size(52, 52),
        side: const BorderSide(color: AppColors.white, width: 2),
      ),
      icon: Icon(memoryIcon(memory.kind), color: AppColors.white),
      onPressed: () => showAppSheet<void>(
        context,
        title: 'From ${memory.from}',
        children: (_) => [
          if (memory.image != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: RoomImage(memory.image!, height: 220),
            ),
            const SizedBox(height: 12),
          ],
          Text(memory.text, style: AppText.body()),
        ],
      ),
    );
  }
}

class Preview3dScreen extends StatelessWidget {
  const Preview3dScreen({
    super.key,
    required this.title,
    required this.photos,
    this.memories = const [],
  });

  final String title;
  final List<String> photos;
  final List<Memory> memories;

  static void open(
    BuildContext context, {
    required String title,
    required List<String> photos,
    List<Memory> memories = const [],
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Preview3dScreen(
          title: title,
          photos: photos,
          memories: memories,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        title: Text(title, style: AppText.heading(18)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: Room3dView(photos: photos, memories: memories)),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(LucideIcons.moveHorizontal, size: 20),
                  const SizedBox(width: 8),
                  Text('Drag to look around', style: AppText.body()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
