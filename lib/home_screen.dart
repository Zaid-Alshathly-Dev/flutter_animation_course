import 'package:flutter/material.dart';
import 'package:flutter_animation_course/counter_screen';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const CounterScreen()));
          },
          child: const Text('Counter Screen'),
        ),
      ),
    );
  }
}
