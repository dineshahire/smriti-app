import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.forest).copyWith(
      primary: AppColors.forest,
      surface: AppColors.cream,
      onSurface: AppColors.text,
    ),
    scaffoldBackgroundColor: AppColors.cream,
  );
  return base.copyWith(textTheme: GoogleFonts.interTextTheme(base.textTheme));
}
