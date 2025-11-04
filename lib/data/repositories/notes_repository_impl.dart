import '../../domain/entities/note.dart';
import '../../domain/repositories/notes_repository.dart';
import '../datasources/notes_datasource.dart';

class NotesRepositoryImpl implements NotesRepository {
  final NotesDataSource _notesDataSource;

  NotesRepositoryImpl(this._notesDataSource);

  @override
  Future<List<Note>> getNotes() async {
    try {
      final noteModels = await _notesDataSource.getNotes();
      return noteModels.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Failed to get notes: ${e.toString()}');
    }
  }
}