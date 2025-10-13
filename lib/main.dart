import 'package:flutter/material.dart';

void main() => runApp(const NotesApp());

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      onGenerateRoute: (settings) => switch (settings.name) {
        DetailsRoute.name => MaterialPageRoute(
          builder: (context) {
            final args = settings.arguments as DetailsRoute;
            return DetailsPage(args.note);
          },
        ),
        _ => null,
      },
    );
  }
}

class DetailsRoute {
  static const name = '/details';

  final String note;

  const DetailsRoute(this.note);
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> notes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: notes.isEmpty
          ? EmptyState()
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return NoteItem(
                  note,
                  onPressed: () => edit(context, index),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => add(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void add(BuildContext context) async {
    final newNote = await Navigator.of(context).pushNamed(
      DetailsRoute.name,
      arguments: const DetailsRoute(''),
    );
    if (newNote is String) {
      setState(() {
        notes.add(newNote);
      });
    }
  }

  void edit(BuildContext context, int index) async {
    final updatedNote = await Navigator.of(context).pushNamed(
      DetailsRoute.name,
      arguments: DetailsRoute(notes[index]),
    );
    if (updatedNote is String) {
      setState(() {
        notes[index] = updatedNote;
      });
    }
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('No data'),
    );
  }
}

class NoteItem extends StatelessWidget {
  final String note;
  final VoidCallback onPressed;

  const NoteItem(
    this.note, {
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        note.isEmpty ? 'New Note' : note,
        style: TextStyle(
          color: note.isEmpty ? Theme.of(context).colorScheme.outline : null,
        ),
      ),
      onTap: onPressed,
    );
  }
}

class DetailsPage extends StatelessWidget {
  final TextEditingController controller;

  DetailsPage(String text, {super.key})
    : controller = TextEditingController(text: text);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: TextField(
          controller: controller,
          maxLines: null,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Enter your note here',
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => save(context),
        child: const Icon(Icons.save),
      ),
    );
  }

  void save(BuildContext context) => Navigator.of(context).pop(controller.text);
}
