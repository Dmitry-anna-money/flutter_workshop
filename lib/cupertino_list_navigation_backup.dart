import 'package:flutter/cupertino.dart';

void main() {
  runApp(const ListApp());
}

class ListApp extends StatelessWidget {
  const ListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      home: HomePage(),
      onGenerateRoute: (settings) => switch (settings.name) {
        DetailsRoute.name => CupertinoPageRoute(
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
  static const name = "/details";

  final String text;

  const DetailsRoute(this.text);
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final list = List.generate(3, (index) => "Text $index");
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text("Home"),
      ),
      child: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) => CupertinoListTile(
          title: Text(list[index]),
          onTap: () => onClick(context, list[index]),
        ),
      ),
    );
  }

  void onClick(BuildContext context, String text) async {
    final result = await Navigator.of(context).pushNamed(
      DetailsRoute.name,
      arguments: DetailsRoute(text),
    );
    if (result != null) {
      print(result);
    }
  }
}

class DetailsPage extends StatelessWidget {
  final String text;

  const DetailsPage(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text("Details"),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text),
            CupertinoButton(
              onPressed: () => Navigator.of(context).pop("Result from details"),
              child: Text('Go back'),
            ),
          ],
        ),
      ),
    );
  }
}
