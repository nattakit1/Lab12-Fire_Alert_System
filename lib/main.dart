import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/fire_provider.dart';
import 'screens/home_screen.dart';
import 'services/notification_service.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider(
      create: (context) {

        final provider = FireProvider();

        provider.loadReports();
        provider.startSimulation(); // 🔥 จำลองเหตุไฟป่า

        return provider;
      },
      child: MaterialApp(
        title: 'Fire Alert Community',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.red,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}