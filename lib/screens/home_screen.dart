import 'package:flutter/material.dart';
import 'map_screen.dart';
import 'report_fire_screen.dart';
import 'history_screen.dart';
import 'fire_status.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget buildMenu(
      BuildContext context, String title, IconData icon, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.red),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fire Alert System"),
        backgroundColor: Colors.red,
      ),
      body: Column(
        children: [

          // 🔥 รูปไฟป่า
          Stack(
            children: [
              Image.asset(
                "assets/images/forest_fire.png",
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),

              Container(
                width: double.infinity,
                height: 180,
                color: Colors.black.withOpacity(0.4),
              ),

              const Positioned(
                bottom: 20,
                left: 20,
                child: Text(
                  "แอพแจ้งเตือนไฟป่าของชุมชน",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            ],
          ),

          const SizedBox(height: 15),

          // เมนู
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [

                  buildMenu(
                    context,
                    "แจ้งเหตุไฟป่า",
                    Icons.local_fire_department,
                    const ReportFireScreen(),
                  ),

                  buildMenu(
                    context,
                    "ดูแผนที่",
                    Icons.map,
                    const MapScreen(),
                  ),

                  buildMenu(
                    context,
                    "ประวัติการแจ้งเหตุ",
                    Icons.history,
                    const HistoryScreen(),
                  ),

                  buildMenu(
                    context,
                    "สถานการณ์ไฟป่า",
                    Icons.bar_chart,
                    const StatusScreen(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}