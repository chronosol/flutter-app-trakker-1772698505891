class FitnessStat {
  final String type;
  final int value;

  const FitnessStat({required this.type, required this.value});

  FitnessStat copyWith({String? type, int? value}) {
    return FitnessStat(
      type: type ?? this.type,
      value: value ?? this.value,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is FitnessStat &&
        other.type == type &&
        other.value == value;
  }

  @override
  int get hashCode => type.hashCode ^ value.hashCode;

  @override
  String toString() => 'FitnessStat(type: $type, value: $value)';
}