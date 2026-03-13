import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fire_provider.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  Widget buildStat(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FireProvider>();
    final reports = provider.reports;

    int total = reports.length;

    // เหตุวันนี้ (ตัวอย่างง่าย)
    int today = reports.where((r) {
      final now = DateTime.now();
      return r.date.contains("${now.day}");
    }).length;

    // สัปดาห์นี้ (ตัวอย่างง่าย)
    int week = reports.where((r) {
      final now = DateTime.now();
      return r.date.contains("${now.month}");
    }).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("สถานการณ์ไฟป่า"),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                buildStat("เหตุทั้งหมด", total.toString(),
                    Icons.local_fire_department, Colors.red),

                buildStat("วันนี้", today.toString(),
                    Icons.today, Colors.orange),

                buildStat("สัปดาห์นี้", week.toString(),
                    Icons.calendar_view_week, Colors.deepOrange),

                buildStat("พื้นที่เสี่ยง", "3",
                    Icons.location_on, Colors.redAccent),
              ],
            ),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "จุดไฟล่าสุด",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                reverse: true,
                itemCount: reports.length,
                itemBuilder: (context, index) {
                  final fire = reports[index];

                  return Card(
                    child: ListTile(
  leading: const Icon(
    Icons.local_fire_department,
    color: Colors.red,
  ),
  title: Text(fire.location),
  subtitle: Text(
    "ระดับ: ${fire.severity} | เวลา: ${fire.date}",
  ),
)
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}