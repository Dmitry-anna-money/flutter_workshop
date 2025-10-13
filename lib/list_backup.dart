import 'package:flutter/material.dart';

void main() {
  runApp(ListApp());
}

class ListApp extends StatelessWidget {
  const ListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      onGenerateRoute: (settings) => switch (settings.name) {
        DetailsRoute.name => MaterialPageRoute(
          builder: (context) {
            final args = settings.arguments as DetailsRoute;
            return DetailsPage(args.text);
          },
        ),
        _ => null,
      },
    );
  }
}

class DetailsRoute {
  static const String name = '/details';
  final String text;

  DetailsRoute(this.text);
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final list = List.generate(20, (index) => "Item $index");
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) => ListTile(
          title: Text(list[index]),
          onTap: () async {
            final result = await Navigator.pushNamed(
              context,
              DetailsRoute.name,
              arguments: DetailsRoute(list[index]),
            );
            if (result != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(result as String)),
              );
            }
          },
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
      appBar: AppBar(title: Text("Details")),
      body: Center(
        child: Column(
          children: [
            Text(text),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, "Result from $text");
              },
              child: Text("Return result"),
            ),
          ],
        ),
      ),
    );
  }
}
