import 'package:flutter/material.dart';
import 'package:tic_tac_toe/screens/game_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _controller.forward().whenComplete(() {
      if (!mounted) {
        return;
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const GameScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Expanded(
        child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          );
        },
        child: SizedBox.expand(
          child: Image.asset(
            'assets/images/splash_logo_1.png',
            fit: BoxFit.fitHeight,
          ),
        ),
      ),
      )
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:tic_tac_toe/screens/game_screen.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController controller;

//   @override
//   void initState() {
//     super.initState();

//     controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 3),
//     )..forward();

//     controller.forward().whenComplete(() {
//       if (!mounted) {
//         return;
//       }
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const GameScreen()),
//       );
//     });
//   }

//   @override
//   void dispose() {
//     controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xff0D1117),
//       body: AnimatedBuilder(
//         animation: controller,
//         builder: (context, child) {
//           return Transform.scale(
//             scale: controller.value, // increase if needed
//             child: child,
//           );
//         },
//         child: Center(
//           child: SizedBox.expand(
//             child: Image.asset(
//               'assets/images/splash_logo_1.png',
//               fit: BoxFit.fitHeight,
//               // width: 150,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
