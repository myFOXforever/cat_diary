import 'dart:io';

import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/core/backup/backup_providers.dart';
import 'package:cat_diary/core/backup/backup_service.dart';
import 'package:cat_diary/core/export/export_providers.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

class DataBackupPage extends ConsumerStatefulWidget {
  const DataBackupPage({super.key});

  @override
  ConsumerState<DataBackupPage> createState() => _DataBackupPageState();
}

class _DataBackupPageState extends ConsumerState<DataBackupPage> {
  String? _busy;

  bool get _isBusy => _busy != null;

  Future<void> _run(String label, Future<void> Function() action) async {
    if (_isBusy) {
      return;
    }
    setState(() => _busy = label);
    try {
      await action();
    } on BackupException catch (error) {
      _show(error.message);
    } on Object {
      _show('操作失败，请稍后再试');
    } finally {
      if (mounted) {
        setState(() => _busy = null);
      }
    }
  }

  void _show(String message) {
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _exportJson() {
    return _run('正在导出 JSON…', () async {
      final file = await ref.read(exportServiceProvider).exportJson();
      await SharePlus.instance.share(
        ShareParams(
          files: <XFile>[XFile(file.path)],
          subject: '猫咪日记 JSON 导出',
          text: '猫咪日记数据导出',
        ),
      );
      _show('JSON 已生成并打开分享');
    });
  }

  Future<void> _exportCsv() {
    return _run('正在导出 CSV…', () async {
      final files = await ref.read(exportServiceProvider).exportCsv();
      await SharePlus.instance.share(
        ShareParams(
          files: <XFile>[for (final file in files) XFile(file.path)],
          subject: '猫咪日记 CSV 导出',
          text: '猫咪日记 CSV 数据（按数据表分文件）',
        ),
      );
      _show('CSV 已生成并打开分享');
    });
  }

  Future<void> _createBackup() {
    return _run('正在创建备份…', () async {
      final file = await ref.read(backupServiceProvider).createBackup();
      await SharePlus.instance.share(
        ShareParams(
          files: <XFile>[XFile(file.path)],
          subject: '猫咪日记 ZIP 备份',
          text: '猫咪日记完整备份（数据库 + 图片）',
        ),
      );
      _show('备份已生成，请保存到安全位置');
    });
  }

  Future<void> _restoreBackup() async {
    if (_isBusy) {
      return;
    }
    final picked = await FilePicker.pickFile(
      dialogTitle: '选择猫咪日记备份',
      type: FileType.custom,
      allowedExtensions: <String>['zip'],
    );
    final path = picked?.path;
    if (path == null || !mounted) {
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('恢复备份？'),
        content: const Text(
          '恢复会覆盖当前猫咪档案、所有记录和媒体文件，且无法撤销。'
          '建议先创建一份当前备份。',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: const Text('覆盖并恢复'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }

    await _run('正在恢复备份…', () async {
      final result = await ref.read(backupServiceProvider).restore(File(path));
      _show('恢复完成，共恢复 ${result.mediaFiles} 张图片');
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(title: const Text('数据与备份')),
      body: SafeArea(
        top: false,
        child: Column(
          children: <Widget>[
            if (_isBusy) ...<Widget>[
              LinearProgressIndicator(minHeight: 2, color: colors.primary),
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(_busy!, style: textTheme.bodySmall),
              ),
            ],
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                children: <Widget>[
                  AppCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Icon(
                          Icons.lock_outline_rounded,
                          size: 18,
                          color: colors.primaryStrong,
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Text(
                            '数据只保存在本机。导出和备份会打开系统分享面板，'
                            '请保存到你信任的位置。',
                            style: textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const AppSectionHeader(title: '导出'),
                  AppCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: <Widget>[
                        _ActionTile(
                          icon: Icons.data_object_rounded,
                          title: '导出 JSON',
                          subtitle: '包含全部用户数据表的单文件 JSON',
                          enabled: !_isBusy,
                          onTap: _exportJson,
                        ),
                        const Divider(height: 1, indent: 58),
                        _ActionTile(
                          icon: Icons.table_view_rounded,
                          title: '导出 CSV',
                          subtitle: '按数据表拆分为 CSV，可在 Excel 中打开',
                          enabled: !_isBusy,
                          onTap: _exportCsv,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const AppSectionHeader(title: '备份与恢复'),
                  AppCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: <Widget>[
                        _ActionTile(
                          icon: Icons.inventory_2_outlined,
                          title: '创建 ZIP 备份',
                          subtitle: '数据库 + manifest + 全部图片',
                          enabled: !_isBusy,
                          onTap: _createBackup,
                        ),
                        const Divider(height: 1, indent: 58),
                        _ActionTile(
                          icon: Icons.restore_rounded,
                          title: '从备份恢复',
                          subtitle: '选择 ZIP；会覆盖当前数据，请谨慎操作',
                          enabled: !_isBusy,
                          onTap: _restoreBackup,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    '备份恢复前会校验格式与 schema 版本；版本不匹配时会拒绝恢复。',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(fontSize: 10.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: enabled ? onTap : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          children: <Widget>[
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.wash(colors.sand, opacity: 0.45),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 19, color: colors.primaryStrong),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: textTheme.titleSmall?.copyWith(
                      color: enabled ? colors.ink : colors.muted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: textTheme.bodySmall?.copyWith(fontSize: 11),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 19, color: colors.muted),
          ],
        ),
      ),
    );
  }
}
