/// Радиусы скругления, используемые в UI.
enum Radiuses {
  base(12),
  small(8),
  large(16);

  const Radiuses(this.value);

  /// Значение радиуса в logical pixels.
  final double value;
}

