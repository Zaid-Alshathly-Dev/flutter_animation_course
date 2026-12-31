import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _inOriginalPosition = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Slide")),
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
      alignment: Alignment.center,
      children: [
        _buildContainer(Colors.red),
        AnimatedSlide(
          offset: _inOriginalPosition ? Offset(0, 0) : Offset(.50, -.50),

          duration: Duration(seconds: 2),
          child: _buildContainer(Colors.blue),
        ),
      ],
    );
  }

  Widget _button() {
    return ElevatedButton(
      onPressed: () {
        _inOriginalPosition = !_inOriginalPosition;
        setState(() {});
      },
      child: const Text("Animate"),
    ); // ElevatedButton
  }

  Widget _buildContainer(Color color) {
    return Container(height: 50, width: 100, color: color);
  }
}
