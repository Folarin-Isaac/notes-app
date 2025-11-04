import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app/data/datasources/notes_datasource.dart';
import 'package:notes_app/data/repositories/notes_repository_impl.dart';
import 'package:notes_app/domain/entities/note.dart';

void main() {
  late NotesRepositoryImpl notesRepository;
  late NotesDataSourceImpl notesDataSource;

  setUp(() {
    notesDataSource = NotesDataSourceImpl();
    notesRepository = NotesRepositoryImpl(notesDataSource);
  });

  group('NotesRepository', () {
    group('getNotes', () {
      test('should return list of notes', () async {
        final result = await notesRepository.getNotes();

        expect(result, isA<List<Note>>());
        expect(result.length, 5);
        expect(result.first.title, 'Welcome Note');
        expect(result.first.id, '1');
      });

      test('should return notes with proper structure', () async {
        final result = await notesRepository.getNotes();

        for (final note in result) {
          expect(note.id, isNotEmpty);
          expect(note.title, isNotEmpty);
          expect(note.content, isNotEmpty);
          expect(note.createdAt, isA<DateTime>());
          expect(note.updatedAt, isA<DateTime>());
        }
      });

      test('should return notes in expected order', () async {
        final result = await notesRepository.getNotes();

        // Check that we have the expected notes in the expected order
        expect(result.first.title, 'Welcome Note');
        expect(result[1].title, 'Meeting Notes');
        expect(result[2].title, 'Shopping List');
        expect(result[3].title, 'Flutter Development');
        expect(result.last.title, 'Book Ideas');
      });
    });
  });
}