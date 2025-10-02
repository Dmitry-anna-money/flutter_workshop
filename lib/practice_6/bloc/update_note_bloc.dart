import 'package:bloc/bloc.dart';
import 'package:flutter_workshop/practice_6/repository/note_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateNoteBloc extends Bloc<UpdateNoteEvent, UpdateNoteState> {
  final NoteRepository noteRepository;

  UpdateNoteBloc(this.noteRepository) : super(UpdateNoteStateInitial()) {
    on<UpdateNoteEventUpdate>((event, emit) async {
      emit(UpdateNoteStateInitialProcessing());
      try {
        await noteRepository.update(event.id, event.text);
        emit(UpdateNoteStateSuccess());
      } catch (e) {
        emit(UpdateNoteStateError('Failed to add note'));
      }
    });
  }
}

// Event

sealed class UpdateNoteEvent {}

class UpdateNoteEventUpdate extends UpdateNoteEvent {
  final String id;
  final String text;

  UpdateNoteEventUpdate(this.id, this.text);
}

// State

sealed class UpdateNoteState {}

class UpdateNoteStateInitial extends UpdateNoteState {}

class UpdateNoteStateInitialProcessing extends UpdateNoteState {}

class UpdateNoteStateSuccess extends UpdateNoteState {}

class UpdateNoteStateError extends UpdateNoteState {
  final String message;

  UpdateNoteStateError(this.message);
}
