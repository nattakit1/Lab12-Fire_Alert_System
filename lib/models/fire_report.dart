class FireReport {
  int? id;
  String reporter;
  String location;
  String severity;
  String description;
  String date;

  FireReport({
    this.id,
    required this.reporter,
    required this.location,
    required this.severity,
    required this.description,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'reporter': reporter,
      'location': location,
      'severity': severity,
      'description': description,
      'date': date,
    };
  }

  factory FireReport.fromMap(Map<String, dynamic> map) {
    return FireReport(
      id: map['id'],
      reporter: map['reporter'],
      location: map['location'],
      severity: map['severity'],
      description: map['description'],
      date: map['date'],
    );
  }
}