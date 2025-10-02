import 'package:bloc/bloc.dart';
import 'package:flutter_workshop/practice_5/repository/note_repository.dart';

import '../model/note.dart';

class NotesBloc extends Bloc<NotesEvent, NotesState> {
  final NoteRepository repository;

  NotesBloc(this.repository) : super(NotesStateInitial()) {
    on<NotesEventLoad>((event, emit) async {
      emit(NotesStateLoading());
      try {
        final notes = await repository.getAll();
        emit(NotesStateLoaded(notes));
      } catch (e) {
        emit(NotesStateError('Failed to load notes'));
      }
    });
  }
}

// Event

sealed class NotesEvent {}

class NotesEventLoad extends NotesEvent {}

//State

sealed class NotesState {}

class NotesStateInitial extends NotesState {}

class NotesStateLoading extends NotesState {}

class NotesStateLoaded extends NotesState {
  final List<Note> notes;

  NotesStateLoaded(this.notes);
}

class NotesStateError extends NotesState {
  final String message;

  NotesStateError(this.message);
}
