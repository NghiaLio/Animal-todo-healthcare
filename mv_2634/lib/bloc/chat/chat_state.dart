import 'package:equatable/equatable.dart';
import '../../models/chatMessage.dart';

class ChatState extends Equatable {
  final List<ChatMessage> messages;
  final bool isLoading;
  final bool isTyping; // Indicates if the bot is currently typing
  final String? errorMessage;

  const ChatState({
    required this.messages,
    this.isLoading = false,
    this.isTyping = false,
    this.errorMessage,
  });

  factory ChatState.initial() => const ChatState(messages: []);

  ChatState copyWith({
    List<ChatMessage>? messages,
    bool? isLoading,
    bool? isTyping,
    String? errorMessage,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      isTyping: isTyping ?? this.isTyping,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [messages, isLoading, isTyping, errorMessage];
}
