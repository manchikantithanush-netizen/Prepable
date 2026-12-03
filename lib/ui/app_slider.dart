import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Hard-edged slider in the same black-border language as the buttons.
class AppSlider extends StatelessWidget {
  const AppSlider({super.key, required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0);
    return Semantics(
      slider: true,
      value: '${(clamped * 100).round()}%',
      child: LayoutBuilder(
        builder: (context, constraints) {
          const thumb = 28.0;
          final width = constraints.maxWidth;
          final travel = (width - thumb).clamp(0.0, width);
          final left = travel * clamped;

          void update(double dx) {
            if (travel == 0) return;
            onChanged(((dx - thumb / 2) / travel).clamp(0.0, 1.0));
          }

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: (details) => update(details.localPosition.dx),
            onHorizontalDragUpdate: (details) =>
                update(details.localPosition.dx),
            child: SizedBox(
              height: 44,
              width: width,
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  Container(
                    height: 14,
                    decoration: BoxDecoration(
                      color: AppColors.track,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: AppColors.ink, width: 2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 2),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: clamped,
                        child: Container(
                          height: 10,
                          decoration: BoxDecoration(
                            color: AppColors.blue,
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: left,
                    child: Container(
                      width: thumb,
                      height: thumb,
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.ink, width: 2),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColors.ink,
                            offset: Offset(0, 2),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
