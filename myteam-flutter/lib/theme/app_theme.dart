import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

abstract final class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    fontFamily: AppTextStyles.family,
    scaffoldBackgroundColor: AppColors.midnightGreen,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.midnightGreen,
      primary: AppColors.midnightGreen,
      secondary: AppColors.coral,
      error: AppColors.coral,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.midnightGreen,
      foregroundColor: AppColors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
  );
}
