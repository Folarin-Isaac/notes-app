import '../../core/constants/app_constants.dart';
import '../models/note_model.dart';

abstract class NotesDataSource {
  Future<List<NoteModel>> getNotes();
}

class NotesDataSourceImpl implements NotesDataSource {
  @override
  Future<List<NoteModel>> getNotes() async {
    await Future.delayed(const Duration(milliseconds: AppConstants.networkDelay));
    
    final mockNotes = [
      NoteModel(
        id: '1',
        title: 'Welcome Note',
        content: 'Welcome to the Secure Notes app! This is your first note.',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        updatedAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      NoteModel(
        id: '2',
        title: 'Meeting Notes',
        content: 'Important meeting notes:\n• Discuss project timeline\n• Review requirements\n• Assign tasks',
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      NoteModel(
        id: '3',
        title: 'Shopping List',
        content: 'Grocery shopping:\n• Milk\n• Bread\n• Eggs\n• Fruits\n• Vegetables',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        updatedAt: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      NoteModel(
        id: '4',
        title: 'Flutter Development',
        content: 'Flutter best practices:\n• Use Riverpod for state management\n• Follow clean architecture\n• Write comprehensive tests\n• Implement proper error handling',
        createdAt: DateTime.now().subtract(const Duration(hours: 10)),
        updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      NoteModel(
        id: '5',
        title: 'Book Ideas',
        content: 'Ideas for my next book:\n• Flutter in practice\n• Mobile app security\n• Cross-platform development\n• State management patterns',
        createdAt: DateTime.now().subtract(const Duration(hours: 6)),
        updatedAt: DateTime.now().subtract(const Duration(minutes: 30)),
      ),
    ];
    
    return mockNotes;
  }
}