import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/widgets/room_image.dart';

/// The kitchen photo in a white frame, with [overlay] widgets stacked on it.
class RoomPhoto extends StatelessWidget {
  const RoomPhoto({
    super.key,
    required this.path,
    required this.aspectRatio,
    required this.overlay,
  });

  final String path;
  final double aspectRatio;
  final List<Widget> overlay;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: AppShadows.card,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: AspectRatio(
          aspectRatio: aspectRatio,
          child: Stack(
            fit: StackFit.expand,
            children: [
              RoomImage(path, label: 'Photo of the room'),
              ...overlay,
            ],
          ),
        ),
      ),
    );
  }
}
