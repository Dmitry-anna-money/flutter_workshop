import 'package:flutter_workshop/practice_6/bloc/update_note_bloc.dart';
import 'package:get_it/get_it.dart';

import 'bloc/add_note_bloc.dart';
import 'bloc/note_bloc.dart';
import 'bloc/notes_bloc.dart';
import 'repository/note_repository.dart';

final getIt = GetIt.instance;

void configureCodeGenDependencies() {
  getIt.registerLazySingleton(() => NoteRepository());
  getIt.registerFactory(() => NotesBloc(getIt.get()));
  getIt.registerFactory(() => NoteBloc(getIt.get()));
  getIt.registerFactory(() => AddNoteBloc(getIt.get()));
  getIt.registerFactory(() => UpdateNoteBloc(getIt.get()));
}
