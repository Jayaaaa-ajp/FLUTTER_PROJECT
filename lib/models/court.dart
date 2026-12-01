class Court {
  final String id;
  final int number;
  final String name;
  final String description;
  final String? details;

  const Court({
    required this.id,
    required this.number,
    required this.name,
    required this.description,
    this.details,
  });

  /// Amenities, stored as one line per item in `details`.
  List<String> get amenities => (details ?? '')
      .split('\n')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();
}
