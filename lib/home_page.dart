import 'package:flutter/material.dart';
import 'animated_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('หน้าแรก')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AnimatedPage()),
            );
          },
          child: Text("ไปหน้า Animation"),
        ),
      ),
    );
  }
}
