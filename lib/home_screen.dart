import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _greenController;
  late AnimationController _yellowController;
  late Animation<AlignmentGeometry> _greenAnimation;
  late Animation<AlignmentGeometry> _yellowAnimation;

  @override
  void initState() {
    super.initState();

    // AnimationStatus.completed;
    // AnimationStatus.forward;
    // AnimationStatus.reverse;
    // AnimationStatus.dismissed;

    _greenController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
      reverseDuration: const Duration(seconds: 4),
    );

    _yellowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
      reverseDuration: const Duration(seconds: 4),
    );

    _greenAnimation = Tween<AlignmentGeometry>(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ).animate(_greenController);

    _yellowAnimation = Tween<AlignmentGeometry>(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ).animate(_yellowController);

    // _greenController.addStatusListener((status) {
    //   // print("########################$status");
    //   if ((_greenController.status == AnimationStatus.completed) &&
    //       (_yellowController.status == AnimationStatus.dismissed)) {
    //     _yellowController.forward();
    //   }

    //   if ((_greenController.status == AnimationStatus.dismissed) &&
    //       (_yellowController.status == AnimationStatus.completed)) {
    //     _yellowController.reverse();
    //   }
    // });

    // _greenAnimation.addListener(() {
    //   print("Animation value###############");
    //   print(_greenAnimation.value);
    // });

    _greenController.addListener(() {
      // print("Controller value###############");
      // print(_greenController.value);

      if ((_greenController.value >= 0.5) && (_yellowController.value == 0)) {
        _yellowController.forward();
      }
      if ((_greenController.value <= 0.5) && (_yellowController.value == 1)) {
        _yellowController.reverse();
      }
    });
  }

  // @override
  // void dispose() {
  //   _greenController.dispose();
  //   super.dispose();
  // }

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
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      children: [
        ElevatedButton(
          onPressed: () => _greenController.forward(),
          child: const Text("Forward"),
        ),

        ElevatedButton(
          onPressed: () => _greenController.reverse(),
          child: const Text("Reverse"),
        ),

        // ElevatedButton(
        //   onPressed: () => _animationController.stop(),
        //   child: const Text("Stop"),
        // ),

        // ElevatedButton(
        //   onPressed: () => _animationController.reset(),
        //   child: const Text("Reset"),
        // ),

        // ElevatedButton(
        //   onPressed: () => _animationController.repeat(reverse: false),
        //   child: const Text("Repeat (reverse =false)"),
        // ),

        // ElevatedButton(
        //   onPressed: () => _animationController.repeat(reverse: true),
        //   child: const Text("Repeat (reverse = true)"),
        // ),
      ],
    );
  }
}
