class WorkInterval {
  final DateTime start;
  final DateTime end;

  const WorkInterval({
    required this.start,
    required this.end,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WorkInterval && 
           other.start == start && 
           other.end == end;
  }

  @override
  int get hashCode => start.hashCode ^ end.hashCode;

  @override
  String toString() => 'WorkInterval(start: $start, end: $end)';

  WorkInterval copyWith({
    DateTime? start,
    DateTime? end,
  }) {
    return WorkInterval(
      start: start ?? this.start,
      end: end ?? this.end,
    );
  }
}
