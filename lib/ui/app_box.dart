import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text.dart';

/// White card with a hard offset black base for tactile depth.
/// Per UI_STYLE_REPORT: 2 px ink outline, 18 px radius, 4 px downward
/// black base with no blur.
class AppBox extends StatelessWidget {
  const AppBox({super.key, required this.child, this.title, this.trailing});

  final Widget child;
  final String? title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: HardShadowPainter(radius: 18),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.ink, width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (title != null) ...[
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title!.toUpperCase(),
                        style: AppText.caption.copyWith(color: AppColors.muted),
                      ),
                    ),
                    if (trailing != null)
                      Text(
                        trailing!.toUpperCase(),
                        style: AppText.caption.copyWith(color: AppColors.muted),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              child,
            ],
          ),
        ),
      ),
    );
  }
}

/// Paints a solid black rounded-rectangle 4 px below and behind the card,
/// creating a hard tactile depth effect (no blur, no soft shadow).
class HardShadowPainter extends CustomPainter {
  const HardShadowPainter({required this.radius});

  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.ink
      ..style = PaintingStyle.fill;

    final rect = Offset(0, 4) & size;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(radius)),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant HardShadowPainter old) => old.radius != radius;
}
