import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/shared/widgets/app_choice_chip.dart';
import 'package:material_ui/material_ui.dart';

class AppChoiceOption<T> {
  const AppChoiceOption({required this.label, required this.value});

  final String label;
  final T value;
}

class AppChoiceField<T> extends StatelessWidget {
  const AppChoiceField({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    this.helper,
  });

  final String label;
  final T value;
  final List<AppChoiceOption<T>> options;
  final ValueChanged<T> onChanged;
  final String? helper;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(
            color: colors.muted,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            for (final option in options)
              AppChoiceChip(
                label: option.label,
                selected: value == option.value,
                onSelected: () => onChanged(option.value),
              ),
          ],
        ),
        if (helper != null) ...<Widget>[
          const SizedBox(height: 6),
          Text(helper!, style: textTheme.bodySmall?.copyWith(fontSize: 11)),
        ],
      ],
    );
  }
}
