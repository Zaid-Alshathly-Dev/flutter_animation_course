import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  double _turns = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Rotation")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            AnimatedRotation(
              curve: Curves.bounceIn,
              // alignment: Alignment.bottomCenter,
              duration: Duration(seconds: 3),
              turns: _turns,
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

  Row _buttons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () {
            _turns--;
            setState(() {});
          },
          iconSize: 60,
          icon: const Icon(Icons.rotate_left),
        ),
        IconButton(
          onPressed: () {
            _turns++;
            setState(() {});
          },
          iconSize: 60,
          icon: const Icon(Icons.rotate_right),
        ),
      ],
    );
  }
}
