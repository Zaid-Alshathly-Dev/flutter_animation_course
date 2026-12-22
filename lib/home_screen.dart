import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _begin = 100;
  double _end = 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tween Animation Builder')),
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
    return TweenAnimationBuilder(
      duration: const Duration(seconds: 2),
      tween: Tween<double>(begin: _begin, end: _end),
      child: _getColumnWidget(),
      builder: (BuildContext context, double value, Widget? child) {
        print("New Value===============>> ($value)");
        print(">>Build Container");
        return Container(
          decoration: _getBoxDecoration(),
          height: value,
          width: value,
          child: child,
        );
      },
    );
  }

  Widget _getColumnWidget() {
    print(">>>>Build Column");
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _getTextWidget("Builder"),
        _getTextWidget("Vs"),
        _getTextWidget("Child"),
      ],
    );
  }

  Widget _getTextWidget(String text) {
    print('>>>>>>Build "$text" Text');
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buttonWidget() {
    return ElevatedButton(
      onPressed: () {
        _begin = (_begin == 100) ? 200 : 100;
        _end = (_end == 200) ? 100 : 200;
        setState(() {});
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
