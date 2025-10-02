import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_workshop/practice_5/bloc/add_note_bloc.dart';
import 'package:flutter_workshop/practice_5/bloc/note_bloc.dart';
import 'package:flutter_workshop/practice_5/bloc/notes_bloc.dart';
import 'package:flutter_workshop/practice_5/bloc/update_note_bloc.dart';
import 'package:flutter_workshop/practice_5/model/note.dart';
import 'package:flutter_workshop/practice_5/repository/note_repository.dart';

class GetItBlocNotesApp extends StatelessWidget {
  const GetItBlocNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => NoteRepository(),
      child: MaterialApp(
        home: HomePage(),
        onGenerateRoute: (settings) => switch (settings.name) {
          '/edit' => MaterialPageRoute<String?>(
            builder: (context) => DetailsPage.edit(settings.arguments as String),
          ),
          '/create' => MaterialPageRoute<String?>(
            builder: (context) => DetailsPage.create(),
          ),
          _ => null,
        },
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotesBloc(context.read())..add(NotesEventLoad()),
      child: BlocBuilder<NotesBloc, NotesState>(
        builder: (context, state) => Scaffold(
          appBar: AppBar(
            title: const Text('Home'),
          ),
          body: switch (state) {
            NotesStateInitial() => LoadingState(),
            NotesStateLoading() => LoadingState(),
            NotesStateLoaded() => ListView.builder(
              itemCount: state.notes.length,
              itemBuilder: (context, index) {
                final note = state.notes[index];
                return ListTile(
                  title: Text(note.text.isEmpty ? 'Empty Note' : note.text),
                  onTap: () => openNote(context, note),
                );
              },
            ),
            NotesStateError() => ErrorState(
              state.message,
              () => context.read<NotesBloc>().add(NotesEventLoad()),
            ),
          },
          floatingActionButton: FloatingActionButton(
            onPressed: () => createNote(context),
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }

  void openNote(BuildContext context, Note note) async {
    await Navigator.pushNamed(context, '/edit', arguments: note.id);
    context.read<NotesBloc>().add(NotesEventLoad());
  }

  void createNote(BuildContext context) async {
    await Navigator.pushNamed(context, '/create');
    context.read<NotesBloc>().add(NotesEventLoad());
  }
}

class DetailsPage extends StatelessWidget {
  final String? id;
  final TextEditingController controller = TextEditingController();

  DetailsPage.edit(this.id, {super.key});

  DetailsPage.create({super.key}) : id = null;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            final bloc = NoteBloc(context.read());
            if (id != null) bloc.add(NoteEventLoad(id!));
            return bloc;
          },
        ),
        BlocProvider(create: (context) => AddNoteBloc(context.read())),
        BlocProvider(create: (context) => UpdateNoteBloc(context.read())),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<AddNoteBloc, AddNoteState>(
            listener: (context, state) => switch (state) {
              AddNoteStateSuccess() => Navigator.pop(context),
              AddNoteStateError() => showSnackbar(context, state.message),
              _ => null,
            },
          ),
          BlocListener<UpdateNoteBloc, UpdateNoteState>(
            listener: (context, state) => switch (state) {
              UpdateNoteStateSuccess() => Navigator.pop(context),
              UpdateNoteStateError() => showSnackbar(context, state.message),
              _ => null,
            },
          ),
        ],
        child: BlocBuilder<NoteBloc, NoteState>(
          builder: (context, state) => Scaffold(
            appBar: AppBar(
              title: const Text('Details'),
            ),
            body: switch (state) {
              NoteStateInitial() => form(''),
              NoteStateLoading() => LoadingState(),
              NoteStateLoaded() => form(state.note.text),
              NoteStateError() => ErrorState(
                state.message,
                () => context.read<NoteBloc>().add(NoteEventLoad(id!)),
              ),
            },
            floatingActionButton: FloatingActionButton(
              onPressed: () => id == null ? create(context) : update(context),
              child: const Icon(Icons.save),
            ),
          ),
        ),
      ),
    );
  }

  Widget form(String text) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: controller..text = text,
      ),
    );
  }

  void create(BuildContext context) {
    context.read<AddNoteBloc>().add(AddNoteEventAdd(controller.text));
  }

  void update(BuildContext context) {
    context.read<UpdateNoteBloc>().add(UpdateNoteEventUpdate(id!, controller.text));
  }

  void showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}

class LoadingState extends StatelessWidget {
  const LoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(),
    );
  }
}

class ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorState(this.message, this.onRetry, {super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message),
          ElevatedButton(
            onPressed: onRetry,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
