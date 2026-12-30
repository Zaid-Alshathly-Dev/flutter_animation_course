import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _switcher = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Default Text Style")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            AnimatedDefaultTextStyle(
              curve: Curves.easeIn,
              duration: Duration(seconds: 3),
              style: _getTextStyle(),
              child: const Text("Flutter Animation"),
            ),
            const Spacer(),
            _button(),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  TextStyle _getTextStyle() {
    return _switcher
        ? const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w300,
            color: Colors.blue,
          )
        : const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w900,
            color: Colors.red,
          );
  }

  Widget _button() {
    return ElevatedButton(
      onPressed: () {
        _switcher = !_switcher;
        setState(() {});
      },
      child: const Text("Animate"),
    );
  }
}
