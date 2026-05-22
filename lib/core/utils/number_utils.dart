class NumberUtils {
  const NumberUtils._();

  static double roundToPrecision(double value, int precision) {
    final clamped = precision.clamp(0, 10);
    return double.parse(value.toStringAsFixed(clamped));
  }
}
