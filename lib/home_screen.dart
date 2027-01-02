import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _flag = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Positioned Directional")),
      body: Center(
        child: Column(
          children: [
            Expanded(child: _buildStackWidget()), // Expanded
            _button(),
          ],
        ), // Column
      ), // Center
    ); // Scaffold
  }

  Stack _buildStackWidget() {
    return Stack(
      children: [
        AnimatedPositionedDirectional(
          duration: Duration(seconds: 2),
          curve: Curves.fastOutSlowIn,
          height: _flag ? 50 : 200,
          width: _flag ? 200 : 50,
          start: _flag ? 100 : 0,
          top: _flag ? 0 : 100,
          child: _buildContainer(),
        ), // PositionedDirectional
      ],
    ); // Stack
  }

  Widget _button() {
    return ElevatedButton(
      onPressed: () {
        _flag = !_flag;
        setState(() {});
      },
      child: const Text("Animate"),
    ); // ElevatedButton
  }

  Container _buildContainer() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blueAccent,
        borderRadius: BorderRadius.circular(20),
      ), // BoxDecoration
    ); // Container
  }
}
