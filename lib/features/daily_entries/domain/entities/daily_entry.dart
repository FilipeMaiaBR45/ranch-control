class DailyEntry {
  const DailyEntry({
    required this.date,
    required this.cleanTrays,
    required this.deadBirds,
  });

  final DateTime date;
  final int cleanTrays;
  final int deadBirds;
}
