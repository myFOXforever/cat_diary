import 'package:cat_diary/features/cats/presentation/providers/cat_providers.dart';
import 'package:cat_diary/features/cats/presentation/widgets/cat_avatar.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showCatSwitcherSheet(BuildContext context) {
  return showAppBottomSheet<void>(
    context,
    builder: (_) => const CatSwitcherSheet(),
  );
}

class CatSwitcherSheet extends ConsumerWidget {
  const CatSwitcherSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catsAsync = ref.watch(activeCatsProvider);
    final currentId = ref.watch(primaryCatProvider).value?.id;
    final textTheme = Theme.of(context).textTheme;

    Future<void> addCat() async {
      final name = await showDialog<String>(
        context: context,
        builder: (_) => const _AddCatDialog(),
      );
      if (name == null || name.trim().isEmpty || !context.mounted) {
        return;
      }
      final messenger = ScaffoldMessenger.of(context);
      try {
        final cat = await ref.read(catRepositoryProvider).createCat(name);
        ref.read(selectedCatIdProvider.notifier).select(cat.id);
        if (!context.mounted) {
          return;
        }
        Navigator.of(context).pop();
        messenger.showSnackBar(SnackBar(content: Text('已添加 ${cat.name}')));
      } on Object {
        messenger.showSnackBar(const SnackBar(content: Text('添加猫咪失败，请稍后再试')));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(child: Text('切换猫咪', style: textTheme.titleLarge)),
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              tooltip: '关闭',
              icon: const Icon(Icons.close_rounded, size: 20),
            ),
          ],
        ),
        const SizedBox(height: 6),
        catsAsync.when(
          data: (cats) => Column(
            children: <Widget>[
              for (final cat in cats)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CatAvatar(
                    avatarPath: cat.avatarPath,
                    size: 38,
                    background: Theme.of(context).colorScheme.primaryContainer,
                  ),
                  title: Text(cat.name, style: textTheme.titleSmall),
                  subtitle: Text(
                    cat.breed?.isNotEmpty == true ? cat.breed! : '猫咪档案',
                    style: textTheme.bodySmall?.copyWith(fontSize: 11),
                  ),
                  trailing: cat.id == currentId
                      ? Icon(
                          Icons.check_circle_rounded,
                          color: Theme.of(context).colorScheme.primary,
                        )
                      : null,
                  onTap: () {
                    ref.read(selectedCatIdProvider.notifier).select(cat.id);
                    Navigator.of(context).pop();
                  },
                ),
            ],
          ),
          loading: () => const Padding(
            padding: EdgeInsets.all(20),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (error, stackTrace) =>
              const AppEmptyState(emoji: '🌧️', title: '猫咪列表加载失败'),
        ),
        const SizedBox(height: 8),
        AppButton(
          label: '添加另一只猫',
          icon: Icons.add_rounded,
          variant: AppButtonVariant.secondary,
          expand: true,
          onPressed: addCat,
        ),
      ],
    );
  }
}

class _AddCatDialog extends StatefulWidget {
  const _AddCatDialog();

  @override
  State<_AddCatDialog> createState() => _AddCatDialogState();
}

class _AddCatDialogState extends State<_AddCatDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _controller.text.trim();
    if (name.isEmpty) {
      return;
    }
    Navigator.of(context).pop(name);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('添加猫咪'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 30,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _submit(),
        decoration: const InputDecoration(hintText: '猫咪名字'),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        TextButton(onPressed: _submit, child: const Text('创建')),
      ],
    );
  }
}
