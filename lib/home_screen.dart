import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<AlignmentGeometry> _greenAnimation;
  late Animation<AlignmentGeometry> _yellowAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
      reverseDuration: const Duration(seconds: 4),
    );

    _greenAnimation = Tween<AlignmentGeometry>(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ).animate(_animationController);

    _yellowAnimation = Tween<AlignmentGeometry>(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Foo Transition Basics")),
      body: Center(
        child: Column(children: [_stackWidget(), _controlButtons()]),
      ),
    );
  }

  Widget _stackWidget() {
    return Expanded(
      child: Stack(
        children: [
          AlignTransition(
            alignment: _greenAnimation,
            child: const CircleAvatar(backgroundColor: Colors.green),
          ),
          AlignTransition(
            alignment: _yellowAnimation,
            child: const CircleAvatar(backgroundColor: Colors.yellow),
          ),
        ],
      ),
    );
  }

  Widget _controlButtons() {
    return Expanded(
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        children: [
          ElevatedButton(
            onPressed: () => _animationController.forward(),
            child: const Text("Forward"),
          ),

          ElevatedButton(
            onPressed: () => _animationController.reverse(),
            child: const Text("Reverse"),
          ),

          ElevatedButton(
            onPressed: () => _animationController.stop(),
            child: const Text("Stop"),
          ),

          ElevatedButton(
            onPressed: () => _animationController.reset(),
            child: const Text("Reset"),
          ),

          ElevatedButton(
            onPressed: () => _animationController.repeat(reverse: false),
            child: const Text("Repeat (reverse =false)"),
          ),

          ElevatedButton(
            onPressed: () => _animationController.repeat(reverse: true),
            child: const Text("Repeat (reverse = true)"),
          ),
        ],
      ),
    );
  }
}
