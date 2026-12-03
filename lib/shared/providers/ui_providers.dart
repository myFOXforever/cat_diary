import 'package:cat_diary/shared/models/record_type.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum TrendRange {
  week('近7天'),
  month('近30天'),
  quarter('近90天'),
  all('全部');

  const TrendRange(this.label);

  final String label;
}

final trendRangeProvider = NotifierProvider<TrendRangeController, TrendRange>(
  TrendRangeController.new,
);

class TrendRangeController extends Notifier<TrendRange> {
  @override
  TrendRange build() => TrendRange.week;

  void select(TrendRange range) => state = range;
}

/// `null` 代表“全部”筛选。
final recordFilterProvider =
    NotifierProvider<RecordFilterController, RecordType?>(
      RecordFilterController.new,
    );

class RecordFilterController extends Notifier<RecordType?> {
  @override
  RecordType? build() => null;

  void select(RecordType? type) => state = type;
}

enum RecordRangePreset {
  day('单日'),
  week('近7天'),
  month('近30天'),
  all('全部');

  const RecordRangePreset(this.label);

  final String label;
}

final recordRangePresetProvider =
    NotifierProvider<RecordRangePresetController, RecordRangePreset>(
      RecordRangePresetController.new,
    );

class RecordRangePresetController extends Notifier<RecordRangePreset> {
  @override
  RecordRangePreset build() => RecordRangePreset.day;

  void select(RecordRangePreset preset) => state = preset;
}
