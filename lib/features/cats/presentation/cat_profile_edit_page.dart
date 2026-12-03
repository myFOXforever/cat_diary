import 'dart:io';

import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/core/media/media_providers.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/features/cats/domain/cat.dart';
import 'package:cat_diary/features/cats/presentation/providers/cat_providers.dart';
import 'package:cat_diary/features/cats/presentation/widgets/cat_avatar.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class CatProfileEditPage extends ConsumerWidget {
  const CatProfileEditPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catAsync = ref.watch(primaryCatProvider);

    return catAsync.when(
      data: (cat) {
        if (cat == null) {
          return _ScaffoldShell(
            child: Center(
              child: AppEmptyState(
                emoji: '🐱',
                title: '还没有猫咪档案',
                message: '创建默认档案后就可以开始记录啦。',
                action: AppButton(
                  label: '创建默认档案',
                  onPressed: () async {
                    await ref.read(catRepositoryProvider).ensureDefaultCat();
                    ref.invalidate(primaryCatProvider);
                  },
                ),
              ),
            ),
          );
        }
        return CatProfileForm(key: ValueKey<int>(cat.id), cat: cat);
      },
      loading: () => const _ScaffoldShell(
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) => _ScaffoldShell(
        child: Center(
          child: AppEmptyState(
            emoji: '🌧️',
            title: '档案读取失败',
            message: '数据库暂时没有响应，请稍后再试。',
            action: AppButton(
              label: '重新加载',
              variant: AppButtonVariant.secondary,
              onPressed: () => ref.invalidate(primaryCatProvider),
            ),
          ),
        ),
      ),
    );
  }
}

class _ScaffoldShell extends StatelessWidget {
  const _ScaffoldShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.catColors.background,
      appBar: AppBar(title: const Text('猫咪资料')),
      body: SafeArea(top: false, child: child),
    );
  }
}

class CatProfileForm extends ConsumerStatefulWidget {
  const CatProfileForm({super.key, required this.cat});

  final Cat cat;

  @override
  ConsumerState<CatProfileForm> createState() => _CatProfileFormState();
}

class _CatProfileFormState extends ConsumerState<CatProfileForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _birthdayController;
  late final TextEditingController _breedController;
  late final TextEditingController _memoController;

  late DateTime? _birthday;
  late CatGender? _gender;
  late bool? _neutered;
  late String? _avatarPath;
  XFile? _pendingAvatar;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.cat.name);
    _avatarPath = widget.cat.avatarPath;
    _birthday = widget.cat.birthday;
    _birthdayController = TextEditingController(
      text: _birthday == null ? '' : AppDates.shortDayLabel(_birthday!),
    );
    _breedController = TextEditingController(text: widget.cat.breed ?? '');
    _memoController = TextEditingController(text: widget.cat.memo ?? '');
    _gender = widget.cat.gender;
    _neutered = widget.cat.neutered;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _birthdayController.dispose();
    _breedController.dispose();
    _memoController.dispose();
    super.dispose();
  }

  Future<void> _pickBirthday() async {
    final picked = await showAppDatePicker(
      context,
      initialDate: _birthday ?? DateTime(DateTime.now().year - 1),
      firstDate: DateTime(1990),
      helpText: '选择猫咪生日',
    );
    if (picked == null || !mounted) {
      return;
    }
    final birthday = DateUtils.dateOnly(picked);
    setState(() {
      _birthday = birthday;
      _birthdayController.text = AppDates.shortDayLabel(birthday);
    });
  }

  Future<void> _pickAvatar() async {
    if (_saving) {
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    try {
      final image = await ref.read(imageServiceProvider).pickCompressedImage();
      if (image == null || !mounted) {
        return;
      }
      setState(() => _pendingAvatar = image);
    } on Object {
      if (mounted) {
        messenger.showSnackBar(const SnackBar(content: Text('选择照片失败，请稍后再试')));
      }
    }
  }

  Future<void> _save() async {
    final form = _formKey.currentState;
    if (_saving || form == null || !form.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    final storage = ref.read(mediaStorageProvider);
    final oldAvatarPath = _avatarPath;
    String? storedAvatarPath;

    try {
      final pendingAvatar = _pendingAvatar;
      if (pendingAvatar != null) {
        final stored = await storage.storeFile(
          File(pendingAvatar.path),
          mimeType: pendingAvatar.mimeType,
        );
        storedAvatarPath = stored.relativePath;
      }

      await ref
          .read(catRepositoryProvider)
          .updateProfile(
            catId: widget.cat.id,
            name: _nameController.text,
            avatarPath: storedAvatarPath ?? _avatarPath,
            birthday: _birthday,
            gender: _gender,
            breed: _breedController.text,
            neutered: _neutered,
            memo: _memoController.text,
          );

      if (storedAvatarPath != null &&
          oldAvatarPath != null &&
          oldAvatarPath != storedAvatarPath) {
        try {
          await storage.deleteRelative(oldAvatarPath);
        } on Object {
          // 旧头像清理失败不影响已经保存的新头像。
        }
      }

      if (!mounted) {
        return;
      }
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('猫咪档案已保存')));
    } on Object {
      if (storedAvatarPath != null) {
        await storage.deleteRelative(storedAvatarPath);
      }
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text('保存失败，请稍后再试')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final pendingAvatar = _pendingAvatar;
    final avatar = pendingAvatar == null
        ? CatAvatar(
            avatarPath: _avatarPath,
            size: 92,
            background: colors.wash(colors.peach, opacity: 0.55),
          )
        : ClipOval(
            child: Image.file(
              File(pendingAvatar.path),
              width: 92,
              height: 92,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => CatAvatar(
                avatarPath: _avatarPath,
                size: 92,
                background: colors.wash(colors.peach, opacity: 0.55),
              ),
            ),
          );

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: const Text('猫咪资料'),
        actions: <Widget>[
          TextButton(
            key: const Key('cat-save-button'),
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('保存'),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 48),
            children: <Widget>[
              Center(
                child: Column(
                  children: <Widget>[
                    Semantics(
                      button: true,
                      label: '上传猫咪头像',
                      child: InkWell(
                        onTap: _saving ? null : _pickAvatar,
                        customBorder: const CircleBorder(),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: <Widget>[
                            avatar,
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: colors.primaryStrong,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: colors.background,
                                    width: 2,
                                  ),
                                ),
                                child: Icon(
                                  Icons.photo_camera_rounded,
                                  size: 16,
                                  color: colors.surface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    TextButton.icon(
                      key: const Key('cat-avatar-button'),
                      onPressed: _saving ? null : _pickAvatar,
                      icon: const Icon(Icons.photo_camera_outlined, size: 16),
                      label: Text(
                        _avatarPath == null && _pendingAvatar == null
                            ? '上传头像'
                            : '更换头像',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '把猫咪的小档案补完整',
                textAlign: TextAlign.center,
                style: textTheme.titleMedium,
              ),
              const SizedBox(height: 22),
              const AppSectionHeader(title: '基本信息'),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    AppTextField(
                      key: const Key('cat-name-field'),
                      label: '名字',
                      controller: _nameController,
                      hint: '例如：小橘',
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        final name = value?.trim() ?? '';
                        if (name.isEmpty) {
                          return '请输入猫咪名字';
                        }
                        if (name.length > 30) {
                          return '名字最多 30 个字符';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: '生日',
                      controller: _birthdayController,
                      hint: '选择生日',
                      readOnly: true,
                      onTap: _pickBirthday,
                      suffixIcon: IconButton(
                        onPressed: _pickBirthday,
                        tooltip: '选择生日',
                        icon: const Icon(
                          Icons.calendar_today_outlined,
                          size: 18,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    AppChoiceField<CatGender?>(
                      label: '性别',
                      value: _gender,
                      options: const <AppChoiceOption<CatGender?>>[
                        AppChoiceOption<CatGender?>(label: '未填写', value: null),
                        AppChoiceOption<CatGender?>(
                          label: '公猫',
                          value: CatGender.male,
                        ),
                        AppChoiceOption<CatGender?>(
                          label: '母猫',
                          value: CatGender.female,
                        ),
                      ],
                      onChanged: (value) => setState(() => _gender = value),
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: '品种',
                      controller: _breedController,
                      hint: '例如：中华田园猫',
                      textInputAction: TextInputAction.next,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const AppSectionHeader(title: '健康信息'),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    AppChoiceField<bool?>(
                      label: '绝育情况',
                      value: _neutered,
                      options: const <AppChoiceOption<bool?>>[
                        AppChoiceOption<bool?>(label: '未填写', value: null),
                        AppChoiceOption<bool?>(label: '已绝育', value: true),
                        AppChoiceOption<bool?>(label: '未绝育', value: false),
                      ],
                      onChanged: (value) => setState(() => _neutered = value),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '这项信息只用于健康记录参考，可以随时修改。',
                      style: textTheme.bodySmall?.copyWith(fontSize: 11),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const AppSectionHeader(title: '备注'),
              AppCard(
                child: AppTextField(
                  label: '猫咪备注',
                  controller: _memoController,
                  hint: '过敏、习惯、喜欢的事……',
                  maxLines: 4,
                  textInputAction: TextInputAction.newline,
                ),
              ),
              const SizedBox(height: 24),
              AppButton(
                label: _saving ? '保存中…' : '保存档案',
                icon: Icons.check_rounded,
                expand: true,
                onPressed: _saving ? null : _save,
              ),
              const SizedBox(height: 12),
              Text(
                '档案只保存在本机，不会上传到网络。',
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
