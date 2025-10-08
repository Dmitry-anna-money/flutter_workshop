import 'package:flutter/material.dart';

void main() {
  runApp(const HelloApp());
}

class HelloApp extends StatelessWidget {
  const HelloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var text = 'Hello, world!';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            Text(text),
            ElevatedButton(
              onLongPress: () => makeRequest(),
              onPressed: () {
                setState(() {
                  text = 'Hello, Flutter!';
                });
              },
              child: Text('Press me'),
            ),
          ],
        ),
      ),
    );
  }

  void makeRequest() async {
    // Request
    await Future.delayed(Duration(seconds: 2));
    setState(() {
      text = 'Request completed';
    });
  }
}
