import 'package:material_ui/material_ui.dart';

class AppIconBadge extends StatelessWidget {
  const AppIconBadge({
    super.key,
    required this.emoji,
    this.size = 38,
    this.background,
    this.borderRadius,
    this.semanticLabel,
  });

  final String emoji;
  final double size;
  final Color? background;
  final double? borderRadius;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(borderRadius ?? size * 0.34),
        ),
        child: Text(emoji, style: TextStyle(fontSize: size * 0.52, height: 1)),
      ),
    );
  }
}
