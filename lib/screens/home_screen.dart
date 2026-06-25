import 'package:flutter/material.dart';

import '../notification/local_notication_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("local Notification"),
      ),
      body: Center(
        child: ElevatedButton(onPressed: ()async{
          await NoticationHelper.show();
        }, child: Text("Send notification")),
      ),
    );
  }
}
