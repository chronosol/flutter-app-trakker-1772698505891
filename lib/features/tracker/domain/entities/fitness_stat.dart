class FitnessStat {
  final int steps;
  final double kilometers;
  final int calories;

  const FitnessStat({required this.steps, required this.kilometers, required this.calories});

  FitnessStat copyWith({int? steps, double? kilometers, int? calories}) {
    return FitnessStat(
      steps: steps ?? this.steps,
      kilometers: kilometers ?? this.kilometers,
      calories: calories ?? this.calories,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FitnessStat &&
        other.steps == steps &&
        other.kilometers == kilometers &&
        other.calories == calories;
  }

  @override
  int get hashCode => steps.hashCode ^ kilometers.hashCode ^ calories.hashCode;

  @override
  String toString() => 'FitnessStat(steps: $steps, kilometers: $kilometers, calories: $calories)';
}
