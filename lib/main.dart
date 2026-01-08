// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: const MyHomePage(),
//     );
//   }
// }
//
// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key});
//
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _sizeAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _controller =
//     AnimationController(vsync: this, duration: const Duration(seconds: 6))
//       ..repeat(reverse: true);
//
//     _sizeAnimation =
//         Tween<double>(begin: 80, end: 220).animate(CurvedAnimation(
//           parent: _controller,
//           curve: Curves.easeInOut,
//         ));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Multi Color Glow Box")),
//       body: Center(
//         child: AnimatedBuilder(
//           animation: _controller,
//           builder: (context, child) {
//             return Container(
//               width: _sizeAnimation.value,
//               height: _sizeAnimation.value,
//
//               // Animated Multi-Color Gradient
//
//               // decoration: BoxDecoration(
//               //   borderRadius: BorderRadius.circular(20),
//               //   gradient: LinearGradient(
//               //     begin: Alignment.topLeft,
//               //     end: Alignment.bottomRight,
//               //     colors: const [
//               //       Colors.blue,
//               //       Colors.purple,
//               //       Colors.orange,
//               //       Colors.red,
//               //     ],
//               //     stops: [
//               //       0.0,
//               //       _controller.value,
//               //       _controller.value + 0.2,
//               //       1.0,
//               //     ],
//               //   ),
//               //   boxShadow: [
//               //     BoxShadow(
//               //       color: Colors.purple.withOpacity(0.6),
//               //       blurRadius: 25,
//               //       spreadRadius: 5,
//               //     )
//               //   ],
//               // ),
//
//               // neon / LED glow
//               decoration: BoxDecoration(
//                 color: Colors.blue,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.blueAccent,
//                     blurRadius: 30,
//                     spreadRadius: 10,
//                   ),
//                   BoxShadow(
//                     color: Colors.pinkAccent,
//                     blurRadius: 40,
//                     spreadRadius: 5,
//                   ),
//                 ],
//               ),
//               child: const Text(
//                 "Hello Flutter",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                   letterSpacing: 1.2,
//                 ),
//               ),
//
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
// }
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _boxSize;
  late Animation<double> _textScale;

  @override
  void initState() {
    super.initState();

    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 3))
      ..forward();

    _boxSize = Tween<double>(begin: 0, end: 200).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _textScale = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Container(
              width: _boxSize.value,
              height: _boxSize.value,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueAccent.withOpacity(0.8),
                    blurRadius: 30,
                    spreadRadius: 10,
                  ),
                  BoxShadow(
                    color: Colors.pinkAccent.withOpacity(0.6),
                    blurRadius: 40,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Transform.scale(
                scale: _textScale.value, // dot → full text
                child: const Text(
                  "Hello Flutter",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
