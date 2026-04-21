import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import '../../data/repository/chat/chat_repository.dart';
import '../../models/chatMessage.dart';
import 'chat_event.dart';
import 'chat_state.dart';

// NOTE: Set your API key here or using compile-time variables.
final String _apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
final String _apiUrl =
    'https://generativelanguage.googleapis.com/v1beta/models/gemini-3-flash-preview:generateContent';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository repository;

  ChatBloc(this.repository) : super(ChatState.initial()) {
    on<LoadChatHistoryEvent>(_onLoadHistory);
    on<SendMessageEvent>(_onSendMessage);
    on<ClearChatHistoryEvent>(_onClearHistory);
  }

  Future<void> _onLoadHistory(
    LoadChatHistoryEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final messages = await repository.getMessages();
      emit(state.copyWith(messages: messages, isLoading: false));
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to load history',
        ),
      );
    }
  }

  Future<void> _onSendMessage(
    SendMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    // 1. Add User Message
    final userMsg = ChatMessage(
      text: event.text,
      isUser: true,
      timestamp: DateTime.now(),
    );

    // Save to DB and update state
    await repository.insertMessage(userMsg);
    final updatedMessages = List<ChatMessage>.from(state.messages)
      ..add(userMsg);

    emit(
      state.copyWith(
        messages: updatedMessages,
        isTyping: true,
        errorMessage: null,
      ),
    );

    // 2. Call API
    try {
      final responseText = await _callGeminiApi(event.text);

      // 3. Add Bot Message
      final botMsg = ChatMessage(
        text: responseText,
        isUser: false,
        timestamp: DateTime.now(),
      );

      await repository.insertMessage(botMsg);
      final finalMessages = List<ChatMessage>.from(state.messages)
        ..add(userMsg)
        ..add(botMsg);

      emit(state.copyWith(messages: finalMessages, isTyping: false));
    } catch (e) {
      final errorMsg = ChatMessage(
        text: 'Sorry, having some error: $e',
        isUser: false,
        timestamp: DateTime.now(),
      );

      await repository.insertMessage(errorMsg);
      final finalMessages = List<ChatMessage>.from(state.messages)
        ..add(userMsg)
        ..add(errorMsg);

      emit(state.copyWith(messages: finalMessages, isTyping: false));
    }
  }

  Future<void> _onClearHistory(
    ClearChatHistoryEvent event,
    Emitter<ChatState> emit,
  ) async {
    await repository.clearHistory();
    emit(state.copyWith(messages: [], errorMessage: null));
  }

  Future<String> _callGeminiApi(String prompt) async {
    final response = await http.post(
      Uri.parse(_apiUrl),
      headers: {'Content-Type': 'application/json', 'x-goog-api-key': _apiKey},
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {"text": prompt},
            ],
          },
        ],
        "systemInstruction": {
          "parts": [
            {
              "text":
                  "You are a helpful and knowledgeable pet care AI assistant. Answer pet-related questions concisely and friendly. Use Vietnamese if the user asks in Vietnamese.",
            },
          ],
        },
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final candidates = data['candidates'] as List?;
      if (candidates != null && candidates.isNotEmpty) {
        final parts = candidates[0]['content']['parts'] as List?;
        if (parts != null && parts.isNotEmpty) {
          return parts[0]['text'] ?? '';
        }
      }
      return "Xin lỗi, tôi không thể xử lý câu trả lời này. Dữ liệu trả về bị rỗng.";
    } else {
      throw Exception('API Error ${response.statusCode}: ${response.body}');
    }
  }
}
