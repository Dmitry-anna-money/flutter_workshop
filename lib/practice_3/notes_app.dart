import 'package:flutter/material.dart';

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      onGenerateRoute: (settings) => switch (settings.name) {
        '/details' => MaterialPageRoute<String?>(
          builder: (context) => DetailsPage(settings.arguments as String),
        ),
        _ => null,
      },
    );
  }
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
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];
          return ListTile(
            title: Text(note.isEmpty ? 'Empty Note' : note),
            onTap: () => openNote(context, index),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => createNote(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void openNote(BuildContext context, int index) async {
    final String? newNote = await Navigator.pushNamed(context, '/details', arguments: notes[index]);
    if (newNote != null) {
      setState(() => notes[index] = newNote);
    }
  }

  void createNote(BuildContext context) async {
    final String? newNote = await Navigator.pushNamed(context, '/details', arguments: '');
    if (newNote != null) {
      setState(() => notes.add(newNote));
    }
  }
}

class DetailsPage extends StatelessWidget {
  final TextEditingController controller;

  DetailsPage(String text, {super.key}) : controller = TextEditingController(text: text);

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
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pop(context, controller.text),
        child: const Icon(Icons.save),
      ),
    );
  }
}
