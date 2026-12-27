import 'package:material_ui/material_ui.dart';

import '../logic/unit_converter.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab>
    with AutomaticKeepAliveClientMixin {
  final _amount = TextEditingController(text: '1');
  UnitCategory _category = UnitCategory.length;
  Unit _from = Unit.metre;
  Unit _to = Unit.foot;

  // Keeps the entered values when the other tab is open.
  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _selectCategory(UnitCategory category) {
    setState(() {
      _category = category;
      _from = category.units[0];
      _to = category.units[1];
    });
  }

  void _swap() {
    setState(() {
      final previousFrom = _from;
      _from = _to;
      _to = previousFrom;
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final error = validateAmount(_amount.text, _from);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SegmentedButton<UnitCategory>(
          showSelectedIcon: false,
          segments: [
            for (final category in UnitCategory.values)
              ButtonSegment(value: category, label: Text(category.label)),
          ],
          selected: {_category},
          onSelectionChanged: (selection) => _selectCategory(selection.single),
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _amount,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          decoration: InputDecoration(
            labelText: 'Value',
            suffixText: _from.symbol,
            errorText: error,
            border: const OutlineInputBorder(),
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _UnitDropdown(
                key: ValueKey(('from', _from)),
                label: 'From',
                value: _from,
                onChanged: (unit) => setState(() => _from = unit),
              ),
            ),
            IconButton(
              tooltip: 'Swap units',
              onPressed: _swap,
              icon: const Icon(Icons.swap_horiz),
            ),
            Expanded(
              child: _UnitDropdown(
                key: ValueKey(('to', _to)),
                label: 'To',
                value: _to,
                onChanged: (unit) => setState(() => _to = unit),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        if (error == null)
          _ResultCard(
            value: double.parse(_amount.text.trim()),
            from: _from,
            to: _to,
          ),
      ],
    );
  }
}

class _UnitDropdown extends StatelessWidget {
  const _UnitDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final Unit value;
  final ValueChanged<Unit> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<Unit>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: [
        for (final unit in value.category.units)
          DropdownMenuItem(
            value: unit,
            child: Text(unit.label, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (unit) => onChanged(unit!),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({
    required this.value,
    required this.from,
    required this.to,
  });

  final double value;
  final Unit from;
  final Unit to;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onContainer = theme.colorScheme.onPrimaryContainer;
    return Card(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              '${formatResult(value)} ${from.symbol} =',
              style: theme.textTheme.titleMedium?.copyWith(color: onContainer),
            ),
            const SizedBox(height: 4),
            Text(
              '${formatResult(convert(value, from, to))} ${to.symbol}',
              textAlign: TextAlign.center,
              style: theme.textTheme.displaySmall?.copyWith(color: onContainer),
            ),
          ],
        ),
      ),
    );
  }
}
