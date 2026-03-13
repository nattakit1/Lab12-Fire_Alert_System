import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fire_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ประวัติการแจ้งเหตุ"),
        backgroundColor: Colors.red,
      ),
      body: ListView(
        children: const [

          ListTile(
            leading: Icon(Icons.local_fire_department, color: Colors.red),
            title: Text("ไฟป่า"),
            subtitle: Text("ดอยสุเทพ\n12 มี.ค. 2026"),
          ),

          Divider(),

          ListTile(
            leading: Icon(Icons.local_fire_department, color: Colors.orange),
            title: Text("ควันหนา"),
            subtitle: Text("แม่ริม\n10 มี.ค. 2026"),
          ),

        ],
      ),
    );
  }
}