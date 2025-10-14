import 'package:flutter/material.dart';

void main() {
  runApp(ListApp());
}

class ListApp extends StatelessWidget {
  static ListApp of(BuildContext context) =>
      context.findAncestorWidgetOfExactType<ListApp>()!;

  final title = 'List App';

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
  static const name = '/details';

  final String text;

  DetailsRoute(this.text);
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final list = List.generate(100, (index) => "Text $index");
    return Scaffold(
      appBar: AppBar(
        title: Text(ListApp.of(context).title),
      ),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) => ListTile(
          title: Text(list[index]),
          onTap: () {
            Navigator.of(
              context,
            ).pushNamed(
              DetailsRoute.name,
              arguments: DetailsRoute(list[index]),
            );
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
      appBar: AppBar(
        title: Text("Details"),
      ),
      body: Center(
        child: Text(text),
      ),
    );
  }
}

class InhTest extends InheritedWidget {
  const InhTest({
    super.key,
    required Widget child,
  }) : super(child: child);

  static InhTest of(BuildContext context) {
    final InhTest? result = context
        .dependOnInheritedWidgetOfExactType<InhTest>();
    assert(result != null, 'No InhTest found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(InhTest old) {
    return false;
  }
}
