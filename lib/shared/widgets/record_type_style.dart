import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/shared/models/record_type.dart';
import 'package:material_ui/material_ui.dart';

extension RecordTypeVisuals on RecordType {
  Color accentOf(CatDiaryColors colors) => switch (this) {
    RecordType.feeding => colors.peach,
    RecordType.water => colors.blue,
    RecordType.litter => colors.purple,
    RecordType.weight => colors.yellow,
    RecordType.medication => colors.green,
    RecordType.mood => colors.pink,
    RecordType.environment => colors.blue,
    RecordType.photo => colors.sand,
    RecordType.daily => colors.sand,
  };

  Color tintOf(CatDiaryColors colors) {
    return colors.wash(accentOf(colors), opacity: 0.48);
  }
}
