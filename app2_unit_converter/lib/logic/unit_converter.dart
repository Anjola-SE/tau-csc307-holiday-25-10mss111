enum UnitCategory {
  temperature('Temperature'),
  length('Length'),
  weight('Weight');

  const UnitCategory(this.label);
  final String label;

  List<Unit> get units =>
      Unit.values.where((unit) => unit.category == this).toList();
}

/// A unit and how it maps to its category's base unit
/// (Celsius, metre or kilogram): `base = value * scale + offset`.
enum Unit {
  celsius(UnitCategory.temperature, 'Celsius', '°C', 1),
  fahrenheit(
    UnitCategory.temperature,
    'Fahrenheit',
    '°F',
    5 / 9,
    offset: -160 / 9,
  ),
  kelvin(UnitCategory.temperature, 'Kelvin', 'K', 1, offset: -273.15),
  metre(UnitCategory.length, 'Metres', 'm', 1),
  foot(UnitCategory.length, 'Feet', 'ft', 0.3048),
  centimetre(UnitCategory.length, 'Centimetres', 'cm', 0.01),
  kilometre(UnitCategory.length, 'Kilometres', 'km', 1000),
  kilogram(UnitCategory.weight, 'Kilograms', 'kg', 1),
  pound(UnitCategory.weight, 'Pounds', 'lb', 0.45359237),
  gram(UnitCategory.weight, 'Grams', 'g', 0.001);

  const Unit(
    this.category,
    this.label,
    this.symbol,
    this.scale, {
    this.offset = 0,
  });

  final UnitCategory category;
  final String label;
  final String symbol;
  final double scale;
  final double offset;
}

const _absoluteZeroCelsius = -273.15;

double convert(double value, Unit from, Unit to) {
  if (from == to) return value;
  final base = value * from.scale + from.offset;
  return (base - to.offset) / to.scale;
}

/// Returns an error message, or null when [input] can be converted.
String? validateAmount(String input, Unit unit) {
  if (input.trim().isEmpty) return 'Enter a value to convert';
  final value = double.tryParse(input.trim());
  if (value == null || !value.isFinite) return 'Enter a valid number';
  if (unit.category == UnitCategory.temperature) {
    // The small margin keeps exact absolute zero valid after rounding.
    if (value * unit.scale + unit.offset < _absoluteZeroCelsius - 1e-9) {
      return 'That is below absolute zero';
    }
  } else if (value < 0) {
    return '${unit.category.label} cannot be negative';
  }
  return null;
}

/// Formats to six significant digits without trailing zeros.
String formatResult(double value) {
  // Hides floating point noise such as -1.4e-14 for 32 °F.
  if (value.abs() < 1e-9) return '0';
  if (value.abs() >= 1e9 || value.abs() < 1e-4) {
    return value.toStringAsExponential(4);
  }
  final whole = value.abs() >= 1e5;
  final text = whole ? value.toStringAsFixed(2) : value.toStringAsPrecision(6);
  return text.contains('.') ? text.replaceFirst(RegExp(r'\.?0+$'), '') : text;
}
