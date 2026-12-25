import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

/// On the web, shows the app as a 430x932 phone centred in the window.
/// On a real phone it does nothing.
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});

  final Widget child;

  static const _size = Size(430, 932);
  static const _statusBarHeight = 44.0;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return child;

    final media = MediaQuery.of(context);
    final framed =
        media.size.width > _size.width && media.size.height > 500;
    final size = framed
        ? Size(_size.width, media.size.height.clamp(0, _size.height).toDouble())
        : media.size;

    final phone = MediaQuery(
      data: media.copyWith(
        size: size,
        padding: const EdgeInsets.only(top: _statusBarHeight),
      ),
      child: Stack(
        children: [
          child,
          const Positioned(top: 0, left: 0, right: 0, child: _StatusBar()),
        ],
      ),
    );

    if (!framed) return phone;
    return ColoredBox(
      color: AppColors.border,
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: SizedBox.fromSize(size: size, child: phone),
        ),
      ),
    );
  }
}

/// A stand-in for the phone's status bar, so the preview matches the designs.
class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        height: PhoneFrame._statusBarHeight,
        color: AppColors.cream,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          children: [
            Text(
              '9:41',
              style: AppText.body(
                weight: FontWeight.w600,
              ).copyWith(decoration: TextDecoration.none),
            ),
            const Spacer(),
            const Icon(Icons.signal_cellular_alt, size: 18),
            const SizedBox(width: 4),
            const Icon(Icons.wifi, size: 18),
            const SizedBox(width: 4),
            const Icon(Icons.battery_full, size: 20),
          ],
        ),
      ),
    );
  }
}
