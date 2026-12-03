import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text.dart';
import 'dashed_border.dart';

enum _ButtonKind { primary, secondary, destructive, busy }

/// Tactile buttons from the button directory.
///
/// Continue and next actions use [AppButton.primary], the same blue switch
/// as Quick log.
class AppButton extends StatefulWidget {
  const AppButton.primary({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  }) : _kind = _ButtonKind.primary;

  const AppButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  }) : _kind = _ButtonKind.secondary;

  const AppButton.destructive({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = Icons.replay_rounded,
  }) : _kind = _ButtonKind.destructive;

  /// Dashed, low-contrast button. Ignores taps.
  const AppButton.busy({
    super.key,
    required this.label,
    this.icon = Icons.autorenew_rounded,
  }) : _kind = _ButtonKind.busy,
       onPressed = null;

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final _ButtonKind _kind;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _pressed = false;
  bool _hovered = false;

  bool get _enabled =>
      widget._kind != _ButtonKind.busy && widget.onPressed != null;

  double get _depth => widget._kind == _ButtonKind.primary ? 4 : 3;

  @override
  Widget build(BuildContext context) {
    if (!_enabled) {
      return _BusyFace(label: widget.label, icon: widget.icon);
    }

    final inverted =
        widget._kind == _ButtonKind.destructive && (_hovered || _pressed);
    final fill = switch (widget._kind) {
      _ButtonKind.primary => AppColors.blue,
      _ButtonKind.destructive when inverted => AppColors.coral,
      _ => AppColors.card,
    };
    final foreground = switch (widget._kind) {
      _ButtonKind.primary => AppColors.card,
      _ButtonKind.destructive when inverted => AppColors.card,
      _ButtonKind.destructive => AppColors.coral,
      _ => AppColors.ink,
    };
    final border = widget._kind == _ButtonKind.destructive && !inverted
        ? AppColors.coral
        : AppColors.ink;

    const rest = 1.0;
    final pressTravel = widget._kind == _ButtonKind.primary ? 3.0 : _depth;
    final shift = _pressed
        ? rest + pressTravel
        : _hovered
        ? rest - 1
        : rest;

    return Semantics(
      button: true,
      label: widget.label,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.only(top: rest + _depth),
              child: _Face(
                label: widget.label,
                icon: widget.icon,
                fill: AppColors.ink,
                foreground: AppColors.ink,
                border: AppColors.ink,
                hiddenLabel: true,
              ),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 90),
              curve: Curves.easeOut,
              top: shift,
              left: 0,
              right: 0,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (_) => setState(() => _pressed = true),
                onTapCancel: () => setState(() => _pressed = false),
                onTapUp: (_) => setState(() => _pressed = false),
                onTap: widget.onPressed,
                child: _Face(
                  label: widget.label,
                  icon: widget.icon,
                  fill: fill,
                  foreground: foreground,
                  border: border,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BusyFace extends StatelessWidget {
  const _BusyFace({required this.label, required this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: false,
      label: label,
      child: DashedBorder(
        radius: 12,
        color: AppColors.muted,
        child: _Face(
          label: label,
          icon: icon,
          fill: AppColors.disabledFill,
          foreground: AppColors.muted,
          border: Colors.transparent,
        ),
      ),
    );
  }
}

class _Face extends StatelessWidget {
  const _Face({
    required this.label,
    required this.icon,
    required this.fill,
    required this.foreground,
    required this.border,
    this.hiddenLabel = false,
  });

  final String label;
  final IconData? icon;
  final Color fill;
  final Color foreground;
  final Color border;
  final bool hiddenLabel;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        child: Opacity(
          opacity: hiddenLabel ? 0 : 1,
          child: IconTheme(
            data: IconThemeData(color: foreground, size: 18),
            child: DefaultTextStyle(
              style: AppText.button.copyWith(color: foreground),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[Icon(icon), const SizedBox(width: 8)],
                  Flexible(
                    child: Text(
                      label.toUpperCase(),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
