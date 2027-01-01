import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late Animation<Offset> _animation;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
    _animation = Tween<Offset>(
      begin: Offset(0, 0),
      end: Offset(0.5, -1),
    ).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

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
        SlideTransition(
          position: _animation,
          child: _buildContainer(Colors.blue),
        ),
      ],
    );
  }

  Widget _button() {
    return ElevatedButton(
      onPressed: () {
        _animationController.value == 0
            ? _animationController.forward()
            : _animationController.reverse();
        setState(() {});
      },
      child: const Text("Animate"),
    ); // ElevatedButton
  }

  Widget _buildContainer(Color color) {
    return Container(height: 50, width: 100, color: color);
  }
}
