import 'package:flutter/material.dart';

class AnimationDemopage extends StatefulWidget {
  @override
  _AnimationDemoPageState createState() => _AnimationDemoPageState();
}

class _AnimationDemoPageState extends State<AnimationDemopage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    // 1. สร้าง controller
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    // 2. กำหนด Tween จากค่าเริ่มต้น → ปลายทาง
    _animation = Tween<double>(begin: 100, end: 300).animate(_controller)
      ..addListener(() {
        setState(() {}); // อัปเดต UI ทุกเฟรม
      });
    _controller.forward(); // เริ่ม animation
  }

  @override
  void dispose() {
    _controller.dispose(); // เคลียร์ memory
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Basic Animation')),
      body: Center(
        child: Container(
          width: _animation.value,
          height: _animation.value,
          color: Colors.blue,
        ),
      ),
    );
  }
}
