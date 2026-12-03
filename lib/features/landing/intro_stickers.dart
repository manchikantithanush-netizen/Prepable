import 'package:material_ui/material_ui.dart';

import '../../ui/app_colors.dart';
import '../../ui/app_text.dart';

class IntroStickers extends StatelessWidget {
  const IntroStickers({super.key, required this.videoHeight});

  final double videoHeight;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 2,
          top: videoHeight * 0.08,
          child: Transform.rotate(
            angle: -0.1,
            child: const _Sticker(
              label: 'PREDICT & ACE',
              icon: Icons.star_rounded,
              fill: AppColors.lime,
            ),
          ),
        ),
        Positioned(
          right: 2,
          top: videoHeight * 0.28,
          child: Transform.rotate(
            angle: 0.1,
            child: const _Sticker(
              label: 'NO CRAMMING',
              icon: Icons.bolt_rounded,
              fill: AppColors.lime,
            ),
          ),
        ),
      ],
    );
  }
}

class IntroStickerRow extends StatelessWidget {
  const IntroStickerRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: const [
        _Sticker(
          label: 'LIVE ODDS',
          icon: Icons.query_stats_rounded,
          fill: AppColors.blue,
          foreground: AppColors.card,
        ),
        _Sticker(
          label: 'SMART PACING',
          icon: Icons.access_time_rounded,
          fill: AppColors.mutedFill,
        ),
        _Sticker(
          label: 'AP & IB READY',
          icon: Icons.school_outlined,
          fill: AppColors.lime,
        ),
        _Sticker(
          label: 'STAY ON TRACK',
          icon: Icons.gps_fixed_rounded,
          fill: AppColors.blue,
          foreground: AppColors.card,
        ),
        _Sticker(
          label: 'PLAN AHEAD',
          icon: Icons.event_available_rounded,
          fill: AppColors.mutedFill,
        ),
      ],
    );
  }
}

class _Sticker extends StatelessWidget {
  const _Sticker({
    required this.label,
    required this.icon,
    required this.fill,
    this.foreground = AppColors.ink,
  });

  final String label;
  final IconData icon;
  final Color fill;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.ink, width: 2),
        boxShadow: const [
          BoxShadow(
            color: AppColors.ink,
            offset: Offset(3, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: foreground),
            const SizedBox(width: 4),
            Text(
              label,
              style: AppText.caption.copyWith(
                fontSize: 10,
                letterSpacing: 0,
                color: foreground,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
