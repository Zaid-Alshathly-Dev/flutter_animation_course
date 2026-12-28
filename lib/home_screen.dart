import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late Animation<Color?> _animation;
  late AnimationController _animationcontroller;

  @override
  void dispose() {
    _animationcontroller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    _animationcontroller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    );

    _animation = ColorTween(
      begin: Colors.blueAccent,
      end: Colors.deepPurple,
    ).animate(_animationcontroller);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Builder Widget")),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            _containerWidget(),
            const Spacer(),
            _controlButtons(),
          ],
        ),
      ),
    );
  }

  Widget _containerWidget() {
    return AnimatedBuilder(
      animation: _animationcontroller,
      child: _getChildWidget(),
      builder: (context, child) {
        // print("#####################################################");
        // print("##########${_animation.value}");
        // print("##########${_animationcontroller.value}");
        return Container(
          height: 250,
          width: 250,
          color: _animation.value,
          child: child,
        );
      },
    );
  }

  Widget _getChildWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _getTextWidget("Animated"),
        _getTextWidget("Builder"),
        _getTextWidget("Widget"),
      ],
    );
  }

  Widget _getTextWidget(String string) {
    return Text(
      string,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 26,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _controlButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        ElevatedButton(
          onPressed: () {
            _animationcontroller.forward();
          },
          child: const Text("Forward"),
        ),

        ElevatedButton(
          onPressed: () {
            _animationcontroller.reverse();
          },
          child: const Text("Reverse"),
        ),

        ElevatedButton(
          onPressed: () {
            _animationcontroller.stop();
          },
          child: const Text("Stop"),
        ),
      ],
    );
  }
}
