import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/note.dart';
import '../../domain/repositories/notes_repository.dart';
import 'providers.dart';

class NotesState {
  final bool isLoading;
  final List<Note> notes;
  final String? error;

  const NotesState({
    this.isLoading = false,
    this.notes = const [],
    this.error,
  });

  NotesState copyWith({
    bool? isLoading,
    List<Note>? notes,
    String? error,
  }) {
    return NotesState(
      isLoading: isLoading ?? this.isLoading,
      notes: notes ?? this.notes,
      error: error,
    );
  }
}

class NotesNotifier extends StateNotifier<NotesState> {
  final NotesRepository _notesRepository;

  NotesNotifier(this._notesRepository) : super(const NotesState());

  Future<void> fetchNotes() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final notes = await _notesRepository.getNotes();
      state = state.copyWith(
        isLoading: false,
        notes: notes,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

final notesProvider = StateNotifierProvider<NotesNotifier, NotesState>((ref) {
  return NotesNotifier(ref.watch(notesRepositoryProvider));
});