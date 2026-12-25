import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Shows a bundled picture or one saved on this phone.
class RoomImage extends StatelessWidget {
  const RoomImage(
    this.path, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.label,
  });

  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final String? label;

  Widget _missing(BuildContext context, Object error, StackTrace? stack) =>
      Container(
        width: width,
        height: height,
        color: AppColors.mist,
        child: const Icon(Icons.image_outlined, color: AppColors.forest),
      );

  @override
  Widget build(BuildContext context) {
    // Decode camera photos at a smaller size to save memory.
    final cacheWidth = width == null
        ? 1200
        : (width! * MediaQuery.devicePixelRatioOf(context)).round();
    return path.startsWith('assets/')
        ? Image.asset(
            path,
            width: width,
            height: height,
            fit: fit,
            semanticLabel: label,
            excludeFromSemantics: label == null,
            errorBuilder: _missing,
          )
        : Image.file(
            File(path),
            width: width,
            height: height,
            fit: fit,
            cacheWidth: cacheWidth,
            semanticLabel: label,
            excludeFromSemantics: label == null,
            errorBuilder: _missing,
          );
  }
}
