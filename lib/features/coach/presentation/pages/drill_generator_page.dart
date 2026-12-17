import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foot_ai/features/coach/presentation/widgets/position_selecter.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/drill.dart';
import '../../domain/entities/football_position.dart';
import '../../domain/entities/focus_area.dart';

import '../cubit/drill_cubit.dart';
import '../cubit/drill_state.dart';
import '../cubit/playbook_cubit.dart';
import '../cubit/playbook_state.dart';

import '../widgets/drill_card.dart';
import '../widgets/error_view.dart';
import '../widgets/focus_selector.dart';
import '../widgets/failure_message.dart';

class DrillGeneratorPage extends StatefulWidget {
  const DrillGeneratorPage({super.key});

  @override
  State<DrillGeneratorPage> createState() => _DrillGeneratorPageState();
}

class _DrillGeneratorPageState extends State<DrillGeneratorPage> {
  FootballPosition _position = FootballPosition.cb;
  FocusArea _focusArea = FocusArea.footwork;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocBuilder<DrillCubit, DrillState>(
      builder: (context, state) {
        final isLoading = state is DrillLoading;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Train smarter.', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'Generate a personalized football drill.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            Text('Select position', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            PositionSelecter(
              selected: _position,
              enabled: !isLoading,
              onChanged: (position) {
                setState(() {
                  _position = position;
                });
              },
            ),
            const SizedBox(height: 24),
            FocusSelector(
              selected: _focusArea,
              enabled: !isLoading,
              onChanged: (focusArea) {
                setState(() {
                  _focusArea = focusArea;
                });
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: isLoading
                  ? null
                  : () {
                      context.read<DrillCubit>().generateDrill(
                        position: _position,
                        focus: _focusArea,
                      );
                    },
              icon: const Icon(Icons.bolt),
              label: Text(isLoading ? 'Generating...' : 'Generate drill'),
            ),
            const SizedBox(height: 24),
            switch (state) {
              DrillInitial() => const _InitialView(),
              DrillLoading() => const _LoadingView(),
              DrillSuccess(:final drill) => DrillCard(
                drill: drill,
                action: _SaveDrillButton(drill: drill),
              ),
              DrillError(:final failureType) => ErrorView(
                type: failureType,
                onRetry: () {
                  context.read<DrillCubit>().retry();
                },
              ),
            },
          ],
        );
      },
    );
  }
}

class _InitialView extends StatelessWidget {
  const _InitialView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(
            Icons.sports_football_outlined,
            size: 64,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 16),
          Text('Ready to train?', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          const Text(
            'Select your position and focus area '
            'to generate your first drill.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(32),
      child: Column(
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Generating your drill...'),
        ],
      ),
    );
  }
}

class _SaveDrillButton extends StatelessWidget {
  final Drill drill;

  const _SaveDrillButton({required this.drill});

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select(
      (PlaybookCubit cubit) => cubit.state is PlaybookLoading,
    );

    final isSaved = context.select((PlaybookCubit cubit) {
      final state = cubit.state;

      return state is PlaybookSuccess &&
          state.drills.any((savedDrill) => savedDrill.id == drill.id);
    });

    return BlocListener<PlaybookCubit, PlaybookState>(
      listenWhen: (previous, current) {
        return previous is PlaybookLoading && current is PlaybookError;
      },
      listener: (context, state) {
        if (state is PlaybookError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(failureMessage(state.type))));
        }
      },
      child: FilledButton.icon(
        onPressed: isLoading || isSaved
            ? null
            : () {
                context.read<PlaybookCubit>().saveDrill(drill);
              },
        icon: Icon(isSaved ? Icons.check : Icons.bookmark_outline),
        label: Text(
          isSaved
              ? 'Saved to Playbook'
              : isLoading
              ? 'Please wait...'
              : 'Save drill',
        ),
      ),
    );
  }
}
