import 'package:foot_ai/core/error/failure.dart';
import 'package:foot_ai/features/coach/presentation/pages/drill_generator_page.dart';
import 'package:foot_ai/features/coach/presentation/widgets/error_view.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: SafeArea(child: Center(child: DrillGeneratorPage())),
      ),
    );
  }
}
