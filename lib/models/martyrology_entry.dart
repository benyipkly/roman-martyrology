class MartyrologyEntry {
  final DateTime date;
  final String? solemnity; // e.g. "The Solemnity of the Epiphany"
  final String dateString; // "The Sixth Day of January" or "January 6"
  final String
  moonPhase; // "The Moon - First Quarter" - traditional martyrology announces the moon phase
  final List<SaintEntry> saints;

  MartyrologyEntry({
    required this.date,
    this.solemnity,
    required this.dateString,
    required this.moonPhase,
    required this.saints,
  });
}

class SaintEntry {
  final String name;
  final String title; // "Virgin and Martyr", etc.
  final String location;
  final String description;

  SaintEntry({
    required this.name,
    this.title = '',
    this.location = '',
    required this.description,
  });
}
