import 'package:flutter/material.dart';
import 'package:notification_testing/screens/home_screen.dart';
import 'notification/local_notication_helper.dart';
import 'notification/local_notication_helper.dart' as helper;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await helper.NoticationHelper.initiatize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen()
    );
  }
}
