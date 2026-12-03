import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Type scale from the typography directory.
///
/// Display and headings use Space Grotesk. Body, labels, captions, and
/// tabular scores use Hanken Grotesk. Hanken Mono is not a published open
/// font, so captions and scores use Hanken Grotesk with tabular figures.
class AppText {
  const AppText._();

  static const space = 'Space Grotesk';
  static const hanken = 'Hanken Grotesk';

  static const displayHero = TextStyle(
    fontFamily: space,
    fontWeight: FontWeight.w700,
    fontSize: 52,
    height: 72 / 52,
    letterSpacing: -0.8,
    color: AppColors.ink,
  );

  static const pageTitle = TextStyle(
    fontFamily: space,
    fontWeight: FontWeight.w700,
    fontSize: 32,
    height: 40 / 32,
    letterSpacing: -0.4,
    color: AppColors.ink,
  );

  static const sectionHeader = TextStyle(
    fontFamily: space,
    fontWeight: FontWeight.w600,
    fontSize: 24,
    height: 28 / 24,
    letterSpacing: -0.3,
    color: AppColors.ink,
  );

  static const cardTitle = TextStyle(
    fontFamily: space,
    fontWeight: FontWeight.w600,
    fontSize: 18,
    height: 22 / 18,
    color: AppColors.ink,
  );

  static const body = TextStyle(
    fontFamily: hanken,
    fontWeight: FontWeight.w400,
    fontSize: 15,
    height: 22 / 15,
    color: AppColors.ink,
  );

  static const bodyMedium = TextStyle(
    fontFamily: hanken,
    fontWeight: FontWeight.w500,
    fontSize: 15,
    height: 22 / 15,
    color: AppColors.ink,
  );

  static const button = TextStyle(
    fontFamily: hanken,
    fontWeight: FontWeight.w900,
    fontSize: 14,
    height: 1.15,
    letterSpacing: 0.6,
  );

  static const caption = TextStyle(
    fontFamily: hanken,
    fontWeight: FontWeight.w600,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.8,
    color: AppColors.ink,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const tabular = TextStyle(
    fontFamily: hanken,
    fontWeight: FontWeight.w700,
    fontSize: 20,
    height: 26 / 20,
    letterSpacing: 0.2,
    color: AppColors.ink,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
