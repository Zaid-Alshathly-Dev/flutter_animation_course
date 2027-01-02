import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.bounceInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Positioned Transition")),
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
        AnimatedBuilder(
          animation: _animation,
          child: _buildContainer(),
          builder: (context, child) {
            return Positioned(
              height: 150 * _animation.value + 50,
              width: 200 - 150 * _animation.value,
              left: 100 - 100 * _animation.value,
              top: 100 * _animation.value,
              child: child!,
            ); // Positioned
          },
        ),
      ],
    ); // Stack
  }

  Widget _button() {
    return ElevatedButton(
      onPressed: () {
        _animationController.value == 0
            ? _animationController.forward()
            : _animationController.reverse();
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
