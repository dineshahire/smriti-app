import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../room_draft.dart';
import 'step_title.dart';

class DetailsStep extends StatelessWidget {
  const DetailsStep({super.key, required this.draft, required this.onChanged});

  final RoomDraft draft;
  final VoidCallback onChanged;

  static const _methods = [
    (
      BuildMethod.scan,
      LucideIcons.scan,
      'Scan with your phone',
      'Walk around the room with your camera',
    ),
    (
      BuildMethod.photos,
      LucideIcons.images,
      'Upload photos',
      'Use photos you already have',
    ),
    (
      BuildMethod.template,
      LucideIcons.layoutPanelTop,
      'Start from a template',
      'Kitchen, living room or garden',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const StepTitle(
          title: 'Where did Mom feel most at home?',
          subtitle: 'Pick a place she knows well. You can’t get this wrong.',
        ),
        _Field(
          label: 'Name this place',
          hint: RoomDraft.nameHint,
          controller: draft.name,
        ),
        const SizedBox(height: 16),
        _Field(
          label: 'Around which year?',
          hint: RoomDraft.yearHint,
          controller: draft.year,
          keyboardType: TextInputType.number,
          maxLength: 4,
        ),
        const SizedBox(height: 20),
        Text('How would you like to build it?', style: AppText.heading(17)),
        const SizedBox(height: 10),
        for (final (method, icon, title, subtitle) in _methods) ...[
          _MethodTile(
            icon: icon,
            title: title,
            subtitle: subtitle,
            selected: draft.method == method,
            onTap: () {
              draft.method = method;
              onChanged();
            },
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType,
    this.maxLength,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final int? maxLength;

  OutlineInputBorder _border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.body(weight: FontWeight.w600)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLength: maxLength,
          textCapitalization: TextCapitalization.words,
          style: AppText.body(),
          decoration: InputDecoration(
            counterText: '',
            hintText: hint,
            hintStyle: AppText.body(color: AppColors.softText),
            filled: true,
            fillColor: AppColors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            enabledBorder: _border(AppColors.border),
            focusedBorder: _border(AppColors.forest, 2),
          ),
        ),
      ],
    );
  }
}

class _MethodTile extends StatelessWidget {
  const _MethodTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: BorderSide(
        color: selected ? AppColors.forest : AppColors.border,
        width: selected ? 2 : 1,
      ),
    );
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.mist : AppColors.white,
        shape: shape,
        child: InkWell(
          customBorder: shape,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: AppColors.mist,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 20, color: AppColors.forest),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppText.body(weight: FontWeight.w600),
                      ),
                      Text(
                        subtitle,
                        style: AppText.body(
                          size: 14,
                          color: AppColors.softText,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? AppColors.sage : AppColors.white,
                    border: selected
                        ? null
                        : Border.all(color: AppColors.softText),
                  ),
                  child: selected
                      ? const Icon(
                          LucideIcons.check,
                          size: 15,
                          color: AppColors.white,
                        )
                      : null,
                ),
                if (!selected) ...[
                  const SizedBox(width: 6),
                  const Icon(
                    LucideIcons.chevronRight,
                    size: 18,
                    color: AppColors.text,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
