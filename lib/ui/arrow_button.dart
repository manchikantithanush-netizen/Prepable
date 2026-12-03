import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

enum ArrowButtonDirection { back, forward }

class ArrowButton extends StatefulWidget {
  const ArrowButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.direction = ArrowButtonDirection.back,
  });

  final String label;
  final VoidCallback onPressed;
  final ArrowButtonDirection direction;

  @override
  State<ArrowButton> createState() => _ArrowButtonState();
}

class _ArrowButtonState extends State<ArrowButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: widget.onPressed,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Center(
            child: AnimatedSlide(
              duration: const Duration(milliseconds: 90),
              curve: Curves.easeOut,
              offset: _pressed ? const Offset(0.06, 0.06) : Offset.zero,
              child: CustomPaint(
                size: const Size(30, 30),
                painter: _ArrowPainter(
                  color: AppColors.ink,
                  shadowColor: AppColors.lime,
                  direction: widget.direction,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ArrowPainter extends CustomPainter {
  const _ArrowPainter({
    required this.color,
    required this.shadowColor,
    required this.direction,
  });

  final Color color;
  final Color shadowColor;
  final ArrowButtonDirection direction;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.12, size.height * 0.5)
      ..lineTo(size.width * 0.48, size.height * 0.12)
      ..lineTo(size.width * 0.64, size.height * 0.27)
      ..lineTo(size.width * 0.42, size.height * 0.43)
      ..lineTo(size.width * 0.88, size.height * 0.43)
      ..lineTo(size.width * 0.88, size.height * 0.58)
      ..lineTo(size.width * 0.42, size.height * 0.58)
      ..lineTo(size.width * 0.64, size.height * 0.74)
      ..lineTo(size.width * 0.48, size.height * 0.89)
      ..close();

    canvas.save();
    if (direction == ArrowButtonDirection.forward) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    canvas.drawPath(
      path.shift(const Offset(2, 2)),
      Paint()..color = shadowColor,
    );
    canvas.drawPath(path, Paint()..color = color);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ArrowPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.shadowColor != shadowColor ||
      oldDelegate.direction != direction;
}
