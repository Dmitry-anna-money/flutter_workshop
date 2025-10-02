import 'package:flutter/material.dart';

/// Create ListApp
/// Create HomePage
/// Create DetailsPage
/// Add ListView.builder and ListTile
/// On item click navigate to DetailsPage with Navigator.pushNamed
/// On DetailsPage show passed data
class ListApp extends StatelessWidget {
  const ListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      onGenerateRoute: (settings) => switch (settings.name) {
        '/details' => MaterialPageRoute(
          builder: (context) => DetailsPage(settings.arguments as String),
          settings: settings,
        ),
        _ => null,
      },
    );
  }
}

class HomePage extends StatelessWidget {
  final list = List.generate(100, (index) => 'Item $index');

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) => ListTile(
          title: Text(list[index]),
          onTap: () => Navigator.pushNamed(context, '/details', arguments: list[index]),
        ),
      ),
    );
  }
}

class DetailsPage extends StatelessWidget {
  final String text;

  const DetailsPage(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Details'),
      ),
      body: Center(
        child: Text(text),
      ),
    );
  }
}
