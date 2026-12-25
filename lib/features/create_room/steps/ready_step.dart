import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../preview/preview_3d_screen.dart';
import '../room_draft.dart';
import 'room_photo.dart';
import 'step_title.dart';

class ReadyStep extends StatelessWidget {
  const ReadyStep({super.key, required this.draft, required this.onEdit});

  final RoomDraft draft;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final rows = [
      ('Place', draft.displayName),
      ('Year', draft.displayYear),
      ('Built from', draft.method.label),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StepTitle(
          title: draft.photos.isEmpty
              ? 'Add the room’s details'
              : '${draft.displayName} is ready',
          subtitle: 'Take a quick look. You can change anything later.',
          leading: const CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.mist,
            child: Icon(LucideIcons.check, size: 16, color: AppColors.forest),
          ),
        ),
        if (draft.photos.isNotEmpty) RoomPhoto(
          path: draft.photos.first,
          aspectRatio: 4 / 3,
          overlay: [
            Positioned(
              left: 12,
              top: 12,
              right: 12,
              child: Align(
                alignment: Alignment.topLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: const ShapeDecoration(
                    color: AppColors.cream,
                    shape: StadiumBorder(),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        LucideIcons.mapPin,
                        size: 16,
                        color: AppColors.text,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          '${draft.displayName} · ${draft.displayYear}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.body(
                            size: 14,
                            weight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              right: 12,
              bottom: 8,
              child: FilledButton.icon(
                onPressed: () => Preview3dScreen.open(
                  context,
                  title: draft.displayName,
                  photos: draft.photos,
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.white,
                  foregroundColor: AppColors.text,
                  minimumSize: const Size(48, 48),
                ),
                icon: const Icon(LucideIcons.box, size: 18),
                label: Text(
                  'Preview in 3D',
                  style: AppText.body(size: 14, weight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        AppCard(
          radius: 18,
          child: Column(
            children: [
              for (final (i, (label, value)) in rows.indexed) ...[
                if (i > 0) const Divider(height: 1, color: AppColors.border),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 4, 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            text: '$label: ',
                            style: AppText.body(weight: FontWeight.w600),
                            children: [
                              TextSpan(text: value, style: AppText.body()),
                            ],
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: onEdit,
                        style: TextButton.styleFrom(
                          minimumSize: const Size(48, 48),
                        ),
                        child: Text(
                          'Edit',
                          semanticsLabel: 'Edit $label',
                          style: AppText.body(
                            weight: FontWeight.w600,
                            color: AppColors.forest,
                          ).copyWith(decoration: TextDecoration.underline),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        AppCard(
          radius: 18,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(
                LucideIcons.heart,
                size: 22,
                color: AppColors.terracotta,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Next, add photos, songs and voice notes to make it feel '
                  'like home.',
                  style: AppText.body(size: 14, weight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
