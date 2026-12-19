import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _dimension = 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animated Foo Basics')),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 30),
            _containerWidget(),
            const Spacer(),
            _buttonWidget(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _containerWidget() {
    return AnimatedContainer(
      duration: Duration(seconds: 2),
      curve: Curves.easeInBack,
      height: _dimension,
      width: _dimension,
      decoration: _getBoxDecoration(),
    );
  }

  Widget _buttonWidget() {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _dimension = (_dimension == 100) ? 200 : 100;
        });
      },
      child: const Text('Start Animation'),
    );
  }

  BoxDecoration _getBoxDecoration() {
    return BoxDecoration(
      color: Colors.blueAccent,
      borderRadius: BorderRadius.circular(20),
    );
  }
}
