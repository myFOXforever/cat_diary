import 'package:material_ui/material_ui.dart';

/// 猫咪日记的设计令牌。
///
/// 颜色以 `ThemeExtension` 注入，业务组件统一通过
/// `context.catColors` 读取，因此浅色/深色模式不会散落在页面里。
@immutable
class CatDiaryColors extends ThemeExtension<CatDiaryColors> {
  const CatDiaryColors({
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.ink,
    required this.muted,
    required this.primary,
    required this.primaryStrong,
    required this.border,
    required this.shadow,
    required this.peach,
    required this.yellow,
    required this.green,
    required this.pink,
    required this.blue,
    required this.purple,
    required this.sand,
  });

  /// 页面底色：奶油白。
  final Color background;

  /// 卡片底色。
  final Color surface;

  /// 弹层、次级卡片底色。
  final Color surfaceAlt;

  /// 正文颜色。
  final Color ink;

  /// 辅助文字颜色。
  final Color muted;

  /// 主色：蜜桃粉。
  final Color primary;

  /// 用于链接、强调文字的加深主色。
  final Color primaryStrong;

  /// 描边颜色。
  final Color border;

  /// 卡片阴影颜色（已带透明度）。
  final Color shadow;

  final Color peach;
  final Color yellow;
  final Color green;
  final Color pink;
  final Color blue;
  final Color purple;
  final Color sand;

  /// 把强调色以低透明度混合到卡片底色上，得到柔和的色块。
  Color wash(Color accent, {double opacity = 0.18}) {
    return Color.alphaBlend(accent.withValues(alpha: opacity), surface);
  }

  static const light = CatDiaryColors(
    background: Color(0xFFFFF9F3),
    surface: Color(0xFFFFFFFF),
    surfaceAlt: Color(0xFFFFFAF6),
    ink: Color(0xFF51443D),
    muted: Color(0xFFA49489),
    primary: Color(0xFFED9D81),
    primaryStrong: Color(0xFFC9785E),
    border: Color(0xFFF1E7DF),
    shadow: Color(0x1473513A),
    peach: Color(0xFFFFD7C9),
    yellow: Color(0xFFFFE9AE),
    green: Color(0xFFCFE4D1),
    pink: Color(0xFFF7D7D7),
    blue: Color(0xFFD7E8EE),
    purple: Color(0xFFE8DDF1),
    sand: Color(0xFFEFE3D3),
  );

  static const dark = CatDiaryColors(
    background: Color(0xFF1B1613),
    surface: Color(0xFF241E1A),
    surfaceAlt: Color(0xFF2B241F),
    ink: Color(0xFFF5EDE6),
    muted: Color(0xFFB8A79A),
    primary: Color(0xFFF0A98F),
    primaryStrong: Color(0xFFFFB99F),
    border: Color(0xFF3A2F28),
    shadow: Color(0x40000000),
    peach: Color(0xFF5A3A30),
    yellow: Color(0xFF5C4B29),
    green: Color(0xFF3A4E3D),
    pink: Color(0xFF563A40),
    blue: Color(0xFF344A52),
    purple: Color(0xFF493D55),
    sand: Color(0xFF4A3B2C),
  );

  @override
  CatDiaryColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceAlt,
    Color? ink,
    Color? muted,
    Color? primary,
    Color? primaryStrong,
    Color? border,
    Color? shadow,
    Color? peach,
    Color? yellow,
    Color? green,
    Color? pink,
    Color? blue,
    Color? purple,
    Color? sand,
  }) {
    return CatDiaryColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      ink: ink ?? this.ink,
      muted: muted ?? this.muted,
      primary: primary ?? this.primary,
      primaryStrong: primaryStrong ?? this.primaryStrong,
      border: border ?? this.border,
      shadow: shadow ?? this.shadow,
      peach: peach ?? this.peach,
      yellow: yellow ?? this.yellow,
      green: green ?? this.green,
      pink: pink ?? this.pink,
      blue: blue ?? this.blue,
      purple: purple ?? this.purple,
      sand: sand ?? this.sand,
    );
  }

  @override
  CatDiaryColors lerp(ThemeExtension<CatDiaryColors>? other, double t) {
    if (other is! CatDiaryColors) {
      return this;
    }
    return CatDiaryColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryStrong: Color.lerp(primaryStrong, other.primaryStrong, t)!,
      border: Color.lerp(border, other.border, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      peach: Color.lerp(peach, other.peach, t)!,
      yellow: Color.lerp(yellow, other.yellow, t)!,
      green: Color.lerp(green, other.green, t)!,
      pink: Color.lerp(pink, other.pink, t)!,
      blue: Color.lerp(blue, other.blue, t)!,
      purple: Color.lerp(purple, other.purple, t)!,
      sand: Color.lerp(sand, other.sand, t)!,
    );
  }
}

extension CatDiaryColorsX on BuildContext {
  CatDiaryColors get catColors =>
      Theme.of(this).extension<CatDiaryColors>() ?? CatDiaryColors.light;
}
