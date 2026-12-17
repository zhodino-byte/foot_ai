import 'package:material_ui/material_ui.dart';

import '../../domain/entities/drill.dart';

class DrillCard extends StatelessWidget {
  final Drill drill;
  final Widget? action;

  const DrillCard({super.key, required this.drill, this.action});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${drill.position.fullName} · '
              '${drill.focusArea.fullName}',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(drill.title, style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(
                  avatar: const Icon(Icons.timer_outlined, size: 18),
                  label: Text('${drill.durationInMinutes} min'),
                ),
                Chip(label: Text(drill.difficulty.name)),
              ],
            ),
            const SizedBox(height: 12),
            Text(drill.description),
            const Divider(height: 32),
            Text('Instructions', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            for (var i = 0; i < drill.steps.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${i + 1}.', style: theme.textTheme.titleSmall),
                    const SizedBox(width: 12),
                    Expanded(child: Text(drill.steps[i])),
                  ],
                ),
              ),
            if (action != null) ...[
              const Divider(),
              Align(alignment: Alignment.centerRight, child: action!),
            ],
          ],
        ),
      ),
    );
  }
}
