import 'package:flutter/material.dart';
import 'package:nourish/features/home/domain/entity/water_intake_entity.dart';
import 'package:nourish/core/utils/calc/unit_calc.dart';
import 'package:nourish/generated/l10n.dart';

class WaterEntryTile extends StatelessWidget {
  final WaterIntakeEntity entry;
  final bool usesImperialUnits;
  final VoidCallback onDelete;

  const WaterEntryTile({
    super.key,
    required this.entry,
    required this.usesImperialUnits,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final formattedTime = TimeOfDay.fromDateTime(entry.dateTime).format(context);
    final amountText = usesImperialUnits
        ? '${UnitCalc.mlToFlOz(entry.amountMl.toDouble()).round()} ${s.flOzUnit}'
        : '${entry.amountMl} ${s.mlLabel}';

    return ListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      title: Text(
        amountText,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
      subtitle: Text(
        formattedTime,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
      ),
      trailing: Semantics(
        identifier: 'log-water-entry-delete',
        label: 'Delete water entry',
        child: IconButton(
          icon: const Icon(Icons.delete_outline, size: 20),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
