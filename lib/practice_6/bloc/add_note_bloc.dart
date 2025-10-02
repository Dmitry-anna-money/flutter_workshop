import 'package:bloc/bloc.dart';
import 'package:flutter_workshop/practice_6/repository/note_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddNoteBloc extends Bloc<AddNoteEvent, AddNoteState> {
  final NoteRepository noteRepository;

  AddNoteBloc(this.noteRepository) : super(AddNoteStateInitial()) {
    on<AddNoteEventAdd>((event, emit) async {
      emit(AddNoteStateInitialProcessing());
      try {
        await noteRepository.create(event.text);
        emit(AddNoteStateSuccess());
      } catch (e) {
        emit(AddNoteStateError('Failed to add note'));
      }
    });
  }
}

// Event

sealed class AddNoteEvent {}

class AddNoteEventAdd extends AddNoteEvent {
  final String text;

  AddNoteEventAdd(this.text);
}

// State

sealed class AddNoteState {}

class AddNoteStateInitial extends AddNoteState {}

class AddNoteStateInitialProcessing extends AddNoteState {}

class AddNoteStateSuccess extends AddNoteState {}

class AddNoteStateError extends AddNoteState {
  final String message;

  AddNoteStateError(this.message);
}
