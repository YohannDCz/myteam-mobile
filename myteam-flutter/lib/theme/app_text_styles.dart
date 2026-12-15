import 'package:flutter/painting.dart';

import 'app_colors.dart';

/// Typography from the style guide. `height` is a multiplier of `fontSize`.
abstract final class AppTextStyles {
  static const family = 'Livvic';

  static const heroTitle = TextStyle(
    fontFamily: family,
    fontSize: 40,
    height: 1,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static const sectionTitle = TextStyle(
    fontFamily: family,
    fontSize: 32,
    height: 1,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static const h3 = TextStyle(
    fontFamily: family,
    fontSize: 18,
    height: 1.56,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static const body1 = TextStyle(
    fontFamily: family,
    fontSize: 18,
    height: 1.56,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static const body2 = TextStyle(
    fontFamily: family,
    fontSize: 15,
    height: 1.67,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static const intro = TextStyle(
    fontFamily: family,
    fontSize: 15,
    height: 1.87,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static const role = TextStyle(
    fontFamily: family,
    fontSize: 15,
    height: 1.67,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic,
    color: AppColors.white,
  );
}
