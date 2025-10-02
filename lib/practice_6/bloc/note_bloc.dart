import 'package:bloc/bloc.dart';
import 'package:flutter_workshop/practice_6/model/note.dart';
import 'package:flutter_workshop/practice_6/repository/note_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class NoteBloc extends Bloc<NoteEvent, NoteState> {
  final NoteRepository repository;

  NoteBloc(this.repository) : super(NoteStateInitial()) {
    on<NoteEventLoad>((event, emit) async {
      emit(NoteStateLoading());
      try {
        final note = await repository.getById(event.id);
        emit(NoteStateLoaded(note));
      } catch (e) {
        emit(NoteStateError('Note not found'));
      }
    });
  }
}

// Event

sealed class NoteEvent {}

class NoteEventLoad extends NoteEvent {
  final String id;

  NoteEventLoad(this.id);
}

// State

sealed class NoteState {}

class NoteStateInitial extends NoteState {}

class NoteStateLoading extends NoteState {}

class NoteStateLoaded extends NoteState {
  final Note note;

  NoteStateLoaded(this.note);
}

class NoteStateError extends NoteState {
  final String message;

  NoteStateError(this.message);
}
