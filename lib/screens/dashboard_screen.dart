import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fire_provider.dart';
import '../widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<FireProvider>(context);

    int total = provider.reports.length;

    int high = provider.reports
        .where((e) => e.severity == "High")
        .length;

    int medium = provider.reports
        .where((e) => e.severity == "Medium")
        .length;

    int low = provider.reports
        .where((e) => e.severity == "Low")
        .length;

    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          children: [

            StatCard(
              title: "Total Fires",
              value: total.toString(),
              color: Colors.red,
            ),

            StatCard(
              title: "High Risk",
              value: high.toString(),
              color: Colors.orange,
            ),

            StatCard(
              title: "Medium",
              value: medium.toString(),
              color: Colors.yellow,
            ),

            StatCard(
              title: "Low",
              value: low.toString(),
              color: Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}