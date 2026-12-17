import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/drill.dart';

import '../cubit/playbook_cubit.dart';
import '../cubit/playbook_state.dart';

import '../widgets/drill_card.dart';
import '../widgets/error_view.dart';

class SavedPlaybookPage extends StatelessWidget {
  const SavedPlaybookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlaybookCubit, PlaybookState>(
      builder: (context, state) {
        return switch (state) {
          PlaybookInitial() ||
          PlaybookLoading() => const Center(child: CircularProgressIndicator()),

          PlaybookSuccess(:final drills) =>
            drills.isEmpty
                ? const _EmptyPlaybook()
                : _PlaybookList(drills: drills),

          PlaybookError(:final type) => Center(
            child: ErrorView(
              type: type,
              onRetry: () {
                context.read<PlaybookCubit>().loadDrills();
              },
            ),
          ),
        };
      },
    );
  }
}

class _PlaybookList extends StatelessWidget {
  final List<Drill> drills;

  const _PlaybookList({required this.drills});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('My Playbook', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text('${drills.length} saved drills'),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.cloud_off,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  const Text('Available offline'),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            itemCount: drills.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final drill = drills[index];

              return DrillCard(
                key: ValueKey(drill.id),
                drill: drill,
                action: IconButton(
                  tooltip: 'Delete drill',
                  onPressed: () {
                    _confirmDelete(context, drill);
                  },
                  icon: Icon(
                    Icons.delete_outline,
                    color: theme.colorScheme.error,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _confirmDelete(BuildContext context, Drill drill) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete drill?'),
          content: Text(
            '"${drill.title}" will be removed '
            'from your playbook.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (!context.mounted || confirmed != true) return;

    await context.read<PlaybookCubit>().deleteDrill(drill.id);
  }
}

class _EmptyPlaybook extends StatelessWidget {
  const _EmptyPlaybook();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.bookmarks_outlined,
              size: 64,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              'Your playbook is empty',
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Generate and save your first drill '
              'to access it offline.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
