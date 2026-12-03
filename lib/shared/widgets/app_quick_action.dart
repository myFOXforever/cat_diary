import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/shared/models/record_type.dart';
import 'package:cat_diary/shared/widgets/app_icon_badge.dart';
import 'package:cat_diary/shared/widgets/record_type_style.dart';
import 'package:material_ui/material_ui.dart';

class AppQuickAction extends StatelessWidget {
  const AppQuickAction({super.key, required this.type, required this.onTap});

  final RecordType type;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      label: '快速记录${type.label}',
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(17),
          side: BorderSide(color: colors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 3),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                AppIconBadge(
                  emoji: type.emoji,
                  size: 38,
                  background: type.tintOf(colors),
                ),
                const SizedBox(height: 6),
                Text(
                  type.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelSmall?.copyWith(
                    color: colors.ink,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
