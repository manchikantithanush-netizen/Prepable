import 'package:material_ui/material_ui.dart';

import '../../ui/app_colors.dart';
import '../../ui/app_text.dart';
import '../../ui/tactile_panel.dart';

class IntroHighlights extends StatelessWidget {
  const IntroHighlights({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: const [
            Expanded(
              child: _HighlightCard(
                label: 'Predict, live odds',
                title: 'Predict',
                subtitle: 'Live odds',
                icon: Icons.query_stats_rounded,
                iconColor: AppColors.blue,
                iconForeground: AppColors.card,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _HighlightCard(
                label: 'Sync, smart pacing',
                title: 'Sync',
                subtitle: 'Smart pacing',
                icon: Icons.access_time_rounded,
                iconColor: AppColors.lime,
                iconForeground: AppColors.ink,
                verticalPadding: 12,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _HighlightCard(
                label: 'Target, AP and IB 5s',
                title: 'Target',
                subtitle: 'AP & IB 5s',
                icon: Icons.emoji_events_outlined,
                iconColor: const Color(0xFFDCE3FF),
                iconForeground: AppColors.blue,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TactilePanel(
          label: 'High School and AP / IB, tailored grading curve',
          onPressed: () {},
          radius: 18,
          fill: AppColors.mutedFill,
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    shape: BoxShape.circle,
                    border: Border.fromBorderSide(
                      BorderSide(color: AppColors.ink, width: 1.5),
                    ),
                  ),
                  child: SizedBox(
                    width: 34,
                    height: 34,
                    child: Icon(
                      Icons.school_outlined,
                      color: AppColors.blue,
                      size: 19,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'High School & AP / IB',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: AppText.space,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: AppColors.ink,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Tailored grading curve',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: AppText.hanken,
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8),
                Icon(
                  Icons.check_circle_outline_rounded,
                  color: AppColors.blue,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HighlightCard extends StatelessWidget {
  const _HighlightCard({
    required this.label,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.iconForeground,
    this.verticalPadding = 10,
  });

  final String label;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final Color iconForeground;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    return TactilePanel(
      label: label,
      onPressed: () {},
      radius: 18,
      fill: AppColors.card,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: verticalPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: iconColor,
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: AppColors.ink, width: 1.5),
              ),
              child: Icon(icon, color: iconForeground, size: 18),
            ),
            const SizedBox(height: 7),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.cardTitle.copyWith(fontSize: 14),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.caption.copyWith(
                color: AppColors.muted,
                fontSize: 10,
                letterSpacing: 0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
