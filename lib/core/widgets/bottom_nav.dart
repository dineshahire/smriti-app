import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';


class BottomNav extends StatelessWidget {
  const BottomNav({super.key, required this.current});

  final int current;

  static const _paths = ['/', '/rooms', '/family', '/settings'];

  static const _items = [
    (LucideIcons.house, 'Home'),
    (LucideIcons.doorOpen, 'Rooms'),
    (LucideIcons.users, 'Family'),
    (LucideIcons.settings, 'Settings'),
  ];

  static const _shadow = [
    BoxShadow(color: Color(0x1F2B2A28), blurRadius: 16, offset: Offset(0, 4)),
  ];

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x00FAF6F0), AppColors.cream],
          stops: [0, 0.7],
        ),
      ),
      child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 64,
                padding: const EdgeInsets.all(4),
                decoration: const ShapeDecoration(
                  color: AppColors.white,
                  shape: StadiumBorder(),
                  shadows: _shadow,
                ),
                child: Row(
                  children: [
                    for (final (i, (icon, label)) in _items.indexed)
                      Expanded(
                        child: _NavItem(
                          icon: icon,
                          label: label,
                          selected: i == current,
                          onTap: () => context.go(_paths[i]),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 9),
            Semantics(
              button: true,
              label: 'Create a room',
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: _shadow,
                ),
                child: Material(
                  color: AppColors.sage,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => context.push('/create-room'),
                    child: const SizedBox.square(
                      dimension: 66,
                      child: Icon(LucideIcons.plus, color: AppColors.white),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.forest : AppColors.softText;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.mist : Colors.transparent,
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: selected ? () {} : onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 22, color: color),
              const SizedBox(height: 2),
              FittedBox(
                child: Text(
                  label,
                  style: AppText.body(size: 14, color: color, height: 1.3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
