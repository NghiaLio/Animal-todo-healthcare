import '../../../core/database/createTable.dart';
import '../../../models/chatMessage.dart';
import 'chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  @override
  Future<List<ChatMessage>> getMessages() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      tableChatMessages,
      orderBy: '$columnChatId ASC', // Oldest first
    );

    return List.generate(maps.length, (i) {
      return ChatMessage.fromJson(maps[i]);
    });
  }

  @override
  Future<int> insertMessage(ChatMessage message) async {
    final db = await _dbHelper.database;
    return await db.insert(
      tableChatMessages,
      message.toJson()..remove('id'),
    );
  }

  @override
  Future<int> clearHistory() async {
    final db = await _dbHelper.database;
    return await db.delete(tableChatMessages);
  }
}
