import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home'),),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(onPressed: () {

            }, child: Text('get Data')),
          ],
        ),
      ),
    );
  }
}
