import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';

import 'features/coach/presentation/cubit/drill_cubit.dart';
import 'features/coach/presentation/cubit/playbook_cubit.dart';
import 'features/coach/presentation/pages/coach_shell.dart';

class FootAIApp extends StatelessWidget {
  final DrillCubit Function() createDrillCubit;
  final PlaybookCubit Function() createPlaybookCubit;

  const FootAIApp({
    super.key,
    required this.createDrillCubit,
    required this.createPlaybookCubit,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DrillCubit>(create: (_) => createDrillCubit()),
        BlocProvider<PlaybookCubit>(
          lazy: false,
          create: (_) => createPlaybookCubit()..loadDrills(),
        ),
      ],
      child: MaterialApp(
        title: 'AmFoot AI Coach',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const CoachShell(),
      ),
    );
  }
}
