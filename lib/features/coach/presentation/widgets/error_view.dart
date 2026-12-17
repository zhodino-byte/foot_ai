import 'package:foot_ai/core/error/failure.dart';
import 'package:foot_ai/features/coach/presentation/widgets/failure_message.dart';
import 'package:material_ui/material_ui.dart';

class ErrorView extends StatelessWidget {
  final FailureType type;
  final VoidCallback? onRetry;

  const new({super.key, required this.type, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, size: 48, color: theme.colorScheme.error),
          const SizedBox(height: 16),
          Text(
            failureMessage(type),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge,
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ],
      ),
    );
  }
}
