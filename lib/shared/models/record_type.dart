/// 第一版支持的业务记录类型。
///
/// [daily] 不是独立数据表，而是首页“今日状态”的入口；
/// [photo] 最终以 media_attachments 的形式关联到记录或当日笔记。
enum RecordType {
  feeding,
  water,
  litter,
  weight,
  medication,
  mood,
  environment,
  photo,
  daily;

  String get label => switch (this) {
    RecordType.feeding => '饮食',
    RecordType.water => '饮水',
    RecordType.litter => '排泄',
    RecordType.weight => '体重',
    RecordType.medication => '用药',
    RecordType.mood => '状态',
    RecordType.environment => '环境',
    RecordType.photo => '照片',
    RecordType.daily => '今日状态',
  };

  String get emoji => switch (this) {
    RecordType.feeding => '🍗',
    RecordType.water => '💧',
    RecordType.litter => '🐾',
    RecordType.weight => '⚖️',
    RecordType.medication => '💊',
    RecordType.mood => '🥰',
    RecordType.environment => '🌡️',
    RecordType.photo => '📷',
    RecordType.daily => '📝',
  };

  String get description => switch (this) {
    RecordType.feeding => '记录食物类型、投放量、剩余量与实际摄入量；未称剩余量时，摄入量保持未知。',
    RecordType.water => '区分主动饮水与湿粮摄水，统计时不把两者混在一起。',
    RecordType.litter => '记录排尿/排便次数、量、颜色、形态与异常标记，可附加照片。',
    RecordType.weight => '只记录真实称重结果；趋势图不会用估算值填补空日期。',
    RecordType.medication => '记录药品、剂量、用药状态与备注。',
    RecordType.mood => '记录精神、食欲、活动状态与异常表现。',
    RecordType.environment => '记录室内温度、湿度与测量来源。',
    RecordType.photo => '图片存放在应用私有目录，数据库只保存相对路径。',
    RecordType.daily => '用一句话记下今天的整体状态。',
  };
}

/// 已实现完整 CRUD 的记录类型。
const Set<RecordType> coreRecordTypes = <RecordType>{
  RecordType.feeding,
  RecordType.water,
  RecordType.litter,
  RecordType.weight,
  RecordType.medication,
  RecordType.mood,
  RecordType.environment,
  RecordType.photo,
};

extension RecordTypeCoreX on RecordType {
  bool get isCoreRecord => coreRecordTypes.contains(this);
}

/// 首页快捷入口与“添加记录”弹层使用的顺序。
const List<RecordType> quickRecordTypes = <RecordType>[
  RecordType.feeding,
  RecordType.water,
  RecordType.litter,
  RecordType.weight,
  RecordType.medication,
  RecordType.mood,
  RecordType.environment,
  RecordType.photo,
];
