import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text.dart';
import 'dashed_border.dart';

/// One subject in the segmented switcher.
class SubjectPill extends StatelessWidget {
  const SubjectPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.selectedColor = AppColors.blue,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color selectedColor;

  @override
  Widget build(BuildContext context) {
    final fill = selected ? selectedColor : AppColors.card;
    final foreground = selected ? _foregroundOn(fill) : AppColors.ink;
    final dot = selected ? foreground : AppColors.muted;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.ink, width: 2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Text(
                label.toUpperCase(),
                style: AppText.caption.copyWith(color: foreground),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Dashed "+ filter" pill from the subject dock.
class FilterPill extends StatelessWidget {
  const FilterPill({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: DashedBorder(
          radius: 999,
          color: AppColors.ink,
          strokeWidth: 1.6,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.add, size: 14, color: AppColors.ink),
                const SizedBox(width: 4),
                Text(label.toUpperCase(), style: AppText.caption),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum _StatusTone { grade, term, weight, meta, trend }

/// Status badges from the pill row.
class StatusPill extends StatelessWidget {
  const StatusPill.grade(this.label, {super.key}) : _tone = _StatusTone.grade;

  const StatusPill.term(this.label, {super.key}) : _tone = _StatusTone.term;

  const StatusPill.weight(this.label, {super.key}) : _tone = _StatusTone.weight;

  const StatusPill.meta(this.label, {super.key}) : _tone = _StatusTone.meta;

  const StatusPill.trend(this.label, {super.key}) : _tone = _StatusTone.trend;

  final String label;
  final _StatusTone _tone;

  @override
  Widget build(BuildContext context) {
    final fill = switch (_tone) {
      _StatusTone.grade => AppColors.lime,
      _StatusTone.term => AppColors.ink,
      _StatusTone.weight => AppColors.coral,
      _ => AppColors.card,
    };
    final foreground = _foregroundOn(fill);
    final text = _tone == _StatusTone.trend ? label : label.toUpperCase();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.ink, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_tone == _StatusTone.term) ...[
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.lime,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
          ],
          if (_tone == _StatusTone.meta) ...[
            Icon(Icons.menu_book_outlined, size: 14, color: foreground),
            const SizedBox(width: 6),
          ],
          if (_tone == _StatusTone.trend) ...[
            const Icon(Icons.check_circle, size: 14, color: AppColors.lime),
            const SizedBox(width: 6),
          ],
          Text(text, style: AppText.caption.copyWith(color: foreground)),
        ],
      ),
    );
  }
}

Color _foregroundOn(Color background) {
  return background.computeLuminance() > 0.55 ? AppColors.ink : AppColors.card;
}
