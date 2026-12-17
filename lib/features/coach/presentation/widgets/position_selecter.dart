import 'package:foot_ai/features/coach/domain/entities/football_position.dart';
import 'package:material_ui/material_ui.dart';

class PositionSelecter extends StatelessWidget {
  final FootballPosition selected;
  final ValueChanged<FootballPosition> onChanged;
  final bool enabled;

  const new({
    super.key,
    required this.selected,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: FootballPosition.values.map((position) {
        return ChoiceChip(
          label: Text(position.code),
          selected: selected == position,
          onSelected: enabled
              ? (isSelected) {
                  if (isSelected) {
                    onChanged(position);
                  }
                }
              : null,
        );
      }).toList(),
    );
  }
}
