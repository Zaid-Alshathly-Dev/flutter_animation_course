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
    Curve : 
    _animationController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_animationController);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Rotation")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            RotationTransition(
              turns: _animation,
              child: const FlutterLogo(size: 150),
            ),
            const Spacer(),
            _buttons(),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buttons() {
    return ElevatedButton(
      onPressed: () {
        _animationController.value == 0
            ? _animationController.forward()
            : _animationController.reverse();
      },
      child: Text("Animate"),
    );
  }
}
