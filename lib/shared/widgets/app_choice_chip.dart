import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppChoiceChip extends StatelessWidget {
  const AppChoiceChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;

    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      showCheckmark: false,
      backgroundColor: colors.surface,
      selectedColor: colors.primary.withValues(alpha: 0.16),
      side: BorderSide(
        color: selected
            ? colors.primary.withValues(alpha: 0.35)
            : colors.border,
      ),
      shape: const StadiumBorder(),
      labelStyle: TextStyle(
        color: selected ? colors.primaryStrong : colors.muted,
        fontSize: 12,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
      ),
      labelPadding: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    );
  }
}
