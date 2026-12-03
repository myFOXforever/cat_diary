import 'package:cat_diary/app/routes.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/shared/models/record_type.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

void openRecordEntry(
  BuildContext context, {
  required RecordType type,
  required DateTime day,
  int? recordId,
}) {
  if (!type.isCoreRecord) {
    return;
  }
  context.pushNamed(
    AppRouteNames.recordEntry,
    queryParameters: <String, String>{
      'type': type.name,
      'day': AppDates.isoDay(day),
      if (recordId != null) 'id': '$recordId',
    },
  );
}
