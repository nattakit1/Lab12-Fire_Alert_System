import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/fire_report.dart';
import 'dart:async';
import 'dart:math';
import '../services/notification_service.dart';

class FireProvider with ChangeNotifier {
  List<FireReport> _reports = [];
  List<FireReport> get reports => _reports;

  final DBHelper _dbHelper = DBHelper();

  Future loadReports() async {
    _reports = await _dbHelper.getReports();
    notifyListeners();
  }

Future addReport(FireReport report) async {

  await _dbHelper.insertReport(report);

  await loadReports();

  await NotificationService.showNotification(report.location);

}

Timer? _simulationTimer;

void startSimulation() {

  const locations = [
    "บ้านแม่กำปอง",
    "ดอยสุเทพ",
    "แม่ริม",
    "แม่แตง",
    "หางดง",
    "ดอยสะเก็ด",
  ];

  const severities = [
    "Low",
    "Medium",
    "High"
  ];

  final random = Random();

  _simulationTimer = Timer.periodic(
    const Duration(seconds: 10),
    (timer) async {

      String location = locations[random.nextInt(locations.length)];
      String severity = severities[random.nextInt(severities.length)];

      final report = FireReport(
        reporter: "Community User",
        location: location,
        severity: severity,
        description: "ตรวจพบควันไฟในพื้นที่",
        date: DateTime.now().toString(),
      );

      await _dbHelper.insertReport(report);

      await loadReports();

      await NotificationService.showNotification(location);
    },
  );
}
}