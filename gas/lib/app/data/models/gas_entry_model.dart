class GasEntry {
  int? id;
  String name;
  double units;
  double rate;
  String date;
  int? returned;
  final bool isUpdated;
  GasEntry({
    this.id,
    required this.name,
    required this.units,
    required this.rate,
    required this.date,
    this.isUpdated = false,
    this.returned,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'units': units,
        'rate': rate,
        'date': date,
        'returned': returned ?? 0,
        'isUpdated': isUpdated ? 1 : 0,
      };

  factory GasEntry.fromMap(Map<String, dynamic> map) => GasEntry(
        id: map['id'] as int?,
        name: map['name'] as String,
        units: (map['units'] as num).toDouble(),
        rate: (map['rate'] as num).toDouble(),
        date: map['date'] as String,
        returned: map.containsKey('returned') ? (map['returned'] as num).toInt() : 0,
        isUpdated: (map['isUpdated'] ?? 0) == 1,
      );

  GasEntry copyWith({
    int? id,
    String? name,
    double? units,
    double? rate,
    String? date,
    int? returned,
    bool? isUpdated,
  }) {
    return GasEntry(
      id: id ?? this.id,
      name: name ?? this.name,
      units: units ?? this.units,
      rate: rate ?? this.rate,
      date: date ?? this.date,
      returned: returned ?? this.returned,
      isUpdated: isUpdated ?? this.isUpdated,
    );
  }
}
