import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Animated Text',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const AnimatedTextScreen(),
    );
  }
}

class AnimatedTextScreen extends StatefulWidget {
  const AnimatedTextScreen({super.key});

  @override
  State<AnimatedTextScreen> createState() => _AnimatedTextScreenState();
}

class _AnimatedTextScreenState extends State<AnimatedTextScreen> {
  bool isAnimated = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Animated Text"),
        centerTitle: true,
      ),
      body: Center(
        child: SizedBox(
          width: double.infinity,
          height: 100,
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeInOut,
            alignment: isAnimated
                ? Alignment.centerRight
                : Alignment.centerLeft,
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: isAnimated ? Colors.red : Colors.blue,
              ),
              child: const Text("Hello Bro"),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            isAnimated = !isAnimated;
          });
        },
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}