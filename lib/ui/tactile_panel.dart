import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class TactilePanel extends StatefulWidget {
  const TactilePanel({
    super.key,
    required this.label,
    required this.onPressed,
    required this.child,
    required this.radius,
    required this.fill,
  });

  final String label;
  final VoidCallback onPressed;
  final Widget child;
  final double radius;
  final Color fill;

  @override
  State<TactilePanel> createState() => _TactilePanelState();
}

class _TactilePanelState extends State<TactilePanel> {
  bool _pressed = false;
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    const depth = 4.0;
    final top = _pressed ? depth : (_hovered ? 0.0 : 1.0);

    return Semantics(
      button: true,
      label: widget.label,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SizedBox(
              width: constraints.maxWidth,
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: depth + 1),
                    child: SizedBox(
                      width: constraints.maxWidth,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.ink,
                          borderRadius: BorderRadius.circular(widget.radius),
                        ),
                        child: widget.child,
                      ),
                    ),
                  ),
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 90),
                    curve: Curves.easeOut,
                    top: top,
                    left: 0,
                    right: 0,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapDown: (_) => setState(() => _pressed = true),
                      onTapCancel: () => setState(() => _pressed = false),
                      onTapUp: (_) => setState(() => _pressed = false),
                      onTap: widget.onPressed,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: widget.fill,
                          borderRadius: BorderRadius.circular(widget.radius),
                          border: Border.all(color: AppColors.ink, width: 2),
                        ),
                        child: widget.child,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
