import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late Animation<double> _animation;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    _animation = Tween<double>(begin: 1, end: 0).animate(_animationController);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Opacity")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            FadeTransition(
              opacity: _animation,
              child: const FlutterLogo(size: 150),
            ),
            const Spacer(),
            _button(),
            const SizedBox(height: 50),
          ],
        ),
      ),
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
    );
  }
}
