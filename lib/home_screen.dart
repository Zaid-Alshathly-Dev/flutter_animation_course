import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late Animation<TextStyle> _animation;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
    _animation = TextStyleTween(
      begin: const TextStyle(
        color: Colors.blue,
        fontSize: 30,
        fontWeight: FontWeight.w300,
      ),
      end: const TextStyle(
        color: Colors.deepPurpleAccent,
        fontSize: 40,
        fontWeight: FontWeight.w600,
      ),
    ).animate(_animationController);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Default Text Style Transition")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            DefaultTextStyleTransition(
              // duration: Duration(seconds:3),
              style: _animation,
              child: Text("Flutter Animation"),
            ),
            const Spacer(),
            _button(),
            const SizedBox(height: 50),
          ], // Column
        ), // Center
      ), // Scaffold
    );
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
}
