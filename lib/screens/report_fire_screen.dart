import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fire_provider.dart';
import '../models/fire_report.dart';

class ReportFireScreen extends StatefulWidget {
  const ReportFireScreen({super.key});

  @override
  State<ReportFireScreen> createState() => _ReportFireScreenState();
}

class _ReportFireScreenState extends State<ReportFireScreen> {

  final reporterController = TextEditingController();
  final locationController = TextEditingController();
  final descriptionController = TextEditingController();

  String severity = "Medium";

  void submitReport() {

    if (locationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("กรุณากรอกสถานที่")),
      );
      return;
    }

    final report = FireReport(
      reporter: reporterController.text.isEmpty
          ? "Anonymous"
          : reporterController.text,
      location: locationController.text,
      severity: severity,
      description: descriptionController.text,
      date: DateTime.now().toString(),
    );

    Provider.of<FireProvider>(context, listen: false)
        .addReport(report);

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("แจ้งเหตุไฟป่าสำเร็จ 🔥")),
    );
  }

  Widget severityButton(String level, Color color) {

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            severity = level;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: severity == level ? color : Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              level,
              style: TextStyle(
                color: severity == level ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("แจ้งเหตุไฟป่า"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "รายงานเหตุไฟป่า",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: reporterController,
                  decoration: const InputDecoration(
                    labelText: "ชื่อผู้แจ้ง",
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
                  controller: locationController,
                  decoration: const InputDecoration(
                    labelText: "สถานที่เกิดเหตุ",
                    prefixIcon: Icon(Icons.location_on),
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  "ระดับความรุนแรง",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    severityButton("Low", Colors.green),
                    severityButton("Medium", Colors.orange),
                    severityButton("High", Colors.red),
                  ],
                ),

                const SizedBox(height: 16),

                TextField(
                  controller: descriptionController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: "รายละเอียดเพิ่มเติม",
                    prefixIcon: Icon(Icons.description),
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.local_fire_department),
                    label: const Text(
                      "แจ้งเหตุไฟป่า",
                      style: TextStyle(fontSize: 18),
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.red,
                    ),
                    onPressed: submitReport,
                  ),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}