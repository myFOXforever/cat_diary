import 'package:cat_diary/features/environment/data/weather_service.dart';
import 'package:cat_diary/features/environment/domain/environment_record.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_form_fields.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_media_mixin.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class EnvironmentFormPage extends ConsumerStatefulWidget {
  const EnvironmentFormPage({super.key, required this.initialDay, this.record});

  final DateTime initialDay;
  final EnvironmentRecord? record;

  @override
  ConsumerState<EnvironmentFormPage> createState() =>
      _EnvironmentFormPageState();
}

class _EnvironmentFormPageState extends ConsumerState<EnvironmentFormPage>
    with RecordMediaFormMixin<EnvironmentFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _temperatureController;
  late final TextEditingController _humidityController;
  late final TextEditingController _noteController;

  late EnvironmentSource _source;
  late DateTime _recordedAt;
  bool _saving = false;
  bool _loadingWeather = false;

  @override
  void initState() {
    super.initState();
    final record = widget.record;
    _source = record?.source ?? EnvironmentSource.manual;
    _recordedAt = record?.recordedAt ?? defaultRecordedAt(widget.initialDay);
    _temperatureController = TextEditingController(
      text: record?.temperatureC == null
          ? ''
          : formatRecordNumber(record!.temperatureC),
    );
    _humidityController = TextEditingController(
      text: record?.humidityPct == null
          ? ''
          : formatRecordNumber(record!.humidityPct),
    );
    _noteController = TextEditingController(text: record?.note ?? '');

    initRecordMedia(
      ownerType: MediaOwnerType.environment,
      ownerId: widget.record?.id,
    );
  }

  @override
  void dispose() {
    disposeRecordMedia();
    _temperatureController.dispose();
    _humidityController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _importWeather() async {
    if (_loadingWeather || _saving) {
      return;
    }
    setState(() => _loadingWeather = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final weather = await ref.read(weatherServiceProvider).currentWeather();
      if (!mounted) {
        return;
      }
      setState(() {
        if (weather.temperatureC != null) {
          _temperatureController.text = formatRecordNumber(
            weather.temperatureC,
            digits: 1,
          );
        }
        if (weather.humidityPct != null) {
          _humidityController.text = formatRecordNumber(
            weather.humidityPct,
            digits: 1,
          );
        }
        _source = EnvironmentSource.weather;
      });

      final parts = <String>[
        if (weather.temperatureC != null)
          '${formatRecordNumber(weather.temperatureC, digits: 1)}℃',
        if (weather.humidityPct != null)
          '湿度 ${formatRecordNumber(weather.humidityPct, digits: 1)}%',
      ];
      final locationNote = weather.approximateLocation ? '（网络大致位置）' : '';
      messenger.showSnackBar(
        SnackBar(content: Text('已导入天气$locationNote：${parts.join(' · ')}')),
      );
    } on WeatherException catch (error) {
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(error.message)));
      }
    } on Object {
      if (mounted) {
        messenger.showSnackBar(const SnackBar(content: Text('获取天气失败，请稍后再试')));
      }
    } finally {
      if (mounted) {
        setState(() => _loadingWeather = false);
      }
    }
  }

  Future<void> _save() async {
    final form = _formKey.currentState;
    if (_saving || form == null || !form.validate()) {
      return;
    }
    final temperature = parseRecordNumber(_temperatureController.text);
    final humidity = parseRecordNumber(_humidityController.text);
    if (temperature == null && humidity == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('温度和湿度至少记录一项')));
      return;
    }
    if (humidity != null && (humidity < 0 || humidity > 100)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('湿度必须在 0 到 100 之间')));
      return;
    }

    final catId = ref.read(primaryCatIdProvider);
    if (catId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('还没有猫咪档案')));
      return;
    }

    final draft = EnvironmentDraft(
      temperatureC: temperature,
      humidityPct: humidity,
      source: _source,
      recordedAt: _recordedAt,
      note: _noteController.text,
    );

    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);

    try {
      final repository = ref.read(environmentRepositoryProvider);
      final int recordId;
      if (widget.record == null) {
        recordId = await repository.create(catId, draft);
      } else {
        recordId = widget.record!.id;
        await repository.update(recordId, draft);
      }

      var mediaFailed = false;
      try {
        await applyRecordMedia(catId: catId, recordId: recordId);
      } on Object {
        mediaFailed = true;
      }

      if (!mounted) {
        return;
      }
      context.pop();
      messenger.showSnackBar(
        SnackBar(content: Text(mediaFailed ? '环境记录已保存，部分照片处理失败' : '环境记录已保存')),
      );
    } on Object {
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text('保存失败，请稍后再试')));
    }
  }

  Future<void> _delete() async {
    final record = widget.record;
    if (record == null || _saving) {
      return;
    }
    final confirmed = await confirmDeleteRecord(context, typeLabel: '环境');
    if (!confirmed || !mounted) {
      return;
    }

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(environmentRepositoryProvider).delete(record.id);
      try {
        await deleteRecordMedia(record.id);
      } on Object {
        // 记录已删除；附件清理失败时保留孤儿文件供后续清理。
      }
      if (!mounted) {
        return;
      }
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('环境记录已删除')));
    } on Object {
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text('删除失败，请稍后再试')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return RecordFormScaffold(
      title: widget.record == null ? '新增环境' : '编辑环境',
      formKey: _formKey,
      saving: _saving,
      onSave: _save,
      onDelete: widget.record == null ? null : _delete,
      children: <Widget>[
        const AppSectionHeader(title: '记录时间'),
        AppCard(
          child: RecordWhenFields(
            value: _recordedAt,
            onChanged: (value) => setState(() => _recordedAt = value),
          ),
        ),
        const SizedBox(height: 20),
        const AppSectionHeader(title: '室内环境'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: AppTextField(
                      key: const Key('environment-temperature-field'),
                      label: '温度',
                      controller: _temperatureController,
                      hint: '例如：24.5',
                      suffixText: '℃',
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        final error = validateOptionalNumber(value);
                        if (error != null) {
                          return error;
                        }
                        final temperature = parseRecordNumber(value);
                        if (temperature != null &&
                            (temperature < -50 || temperature > 80)) {
                          return '温度超出合理范围';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppTextField(
                      key: const Key('environment-humidity-field'),
                      label: '湿度',
                      controller: _humidityController,
                      hint: '例如：55',
                      suffixText: '%',
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        final error = validateOptionalNonNegative(value);
                        if (error != null) {
                          return error;
                        }
                        final humidity = parseRecordNumber(value);
                        if (humidity != null && humidity > 100) {
                          return '不能超过 100';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '温度和湿度至少填写一项，也可以使用手机定位导入当前位置的室外天气。',
                style: textTheme.bodySmall?.copyWith(fontSize: 11),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  key: const Key('environment-weather-button'),
                  onPressed: _loadingWeather || _saving ? null : _importWeather,
                  icon: _loadingWeather
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.cloud_outlined, size: 18),
                  label: Text(_loadingWeather ? '正在获取天气…' : '定位导入天气'),
                ),
              ),
              const SizedBox(height: 8),
              AppChoiceField<EnvironmentSource>(
                label: '数据来源',
                value: _source,
                options: const <AppChoiceOption<EnvironmentSource>>[
                  AppChoiceOption(
                    label: '手动测量',
                    value: EnvironmentSource.manual,
                  ),
                  AppChoiceOption(
                    label: '传感器',
                    value: EnvironmentSource.sensor,
                  ),
                  AppChoiceOption(
                    label: '定位天气',
                    value: EnvironmentSource.weather,
                  ),
                  AppChoiceOption(label: '其他', value: EnvironmentSource.other),
                ],
                onChanged: (value) => setState(() => _source = value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        buildRecordMediaSection(),
        const AppSectionHeader(title: '备注'),
        AppCard(
          child: AppTextField(
            label: '备注（选填）',
            controller: _noteController,
            hint: '开窗、空调、温湿度计位置……',
            maxLines: 3,
            textInputAction: TextInputAction.newline,
          ),
        ),
      ],
    );
  }
}
