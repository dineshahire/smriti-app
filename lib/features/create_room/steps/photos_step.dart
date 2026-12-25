import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/room_image.dart';
import '../../../core/widgets/sheets.dart';
import '../room_draft.dart';
import 'step_title.dart';

class PhotosStep extends StatelessWidget {
  const PhotosStep({super.key, required this.draft, required this.onChanged});

  final RoomDraft draft;
  final VoidCallback onChanged;

  static Future<void> pick(
    BuildContext context,
    RoomDraft draft,
    VoidCallback onChanged,
  ) async {
    try {
      final files = await ImagePicker().pickMultiImage(maxWidth: 1600);
      if (files.isEmpty) return;
      draft.picked = [...draft.picked, for (final f in files) f.path];
      onChanged();
    } catch (error) {
      if (context.mounted) showMessage(context, 'Could not open your photos.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const StepTitle(
          title: 'Add photos of the room',
          subtitle: 'Pick a few that show the walls and favourite corners.',
        ),
        OutlinedButton.icon(
          onPressed: () => pick(context, draft, onChanged),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(56),
          ),
          icon: const Icon(LucideIcons.imagePlus),
          label: Text(
            'Choose photos',
            style: AppText.body(weight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 3,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            for (final path in draft.picked)
              Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: RoomImage(path, width: 130),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      tooltip: 'Remove photo',
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.cream,
                      ),
                      icon: const Icon(LucideIcons.x, size: 16),
                      onPressed: () {
                        draft.picked = [...draft.picked]..remove(path);
                        onChanged();
                      },
                    ),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}
