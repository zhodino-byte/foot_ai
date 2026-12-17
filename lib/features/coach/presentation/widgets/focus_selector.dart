import 'package:material_ui/material_ui.dart';

import '../../domain/entities/focus_area.dart';

class FocusSelector extends StatelessWidget {
  final FocusArea selected;
  final ValueChanged<FocusArea> onChanged;
  final bool enabled;

  const FocusSelector({
    super.key,
    required this.selected,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<FocusArea>(
      initialValue: selected,
      isExpanded: true,
      decoration: const InputDecoration(
        labelText: 'Focus area',
        border: OutlineInputBorder(),
      ),
      items: FocusArea.values.map((focus) {
        return DropdownMenuItem(value: focus, child: Text(focus.fullName));
      }).toList(),
      onChanged: enabled
          ? (value) {
              if (value != null) {
                onChanged(value);
              }
            }
          : null,
    );
  }
}
