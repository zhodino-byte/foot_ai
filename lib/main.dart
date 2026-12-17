import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/di/injection.dart';

import 'features/coach/presentation/cubit/drill_cubit.dart';
import 'features/coach/presentation/cubit/playbook_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  configureDependencies();

  runApp(
    FootAIApp(
      createDrillCubit: () => getIt<DrillCubit>(),
      createPlaybookCubit: () => getIt<PlaybookCubit>(),
    ),
  );
}
