import '../../../models/chatMessage.dart';

abstract class ChatRepository {
  Future<List<ChatMessage>> getMessages();
  Future<int> insertMessage(ChatMessage message);
  Future<int> clearHistory();
}
