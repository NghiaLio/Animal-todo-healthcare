import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/chat/chat_bloc.dart';
import '../bloc/chat/chat_event.dart';
import '../bloc/chat/chat_state.dart';
import '../models/chatMessage.dart';
import '../data/repository/chat/chat_repository_impl.dart';
import '../core/theme/theme.dart';
import '../core/constant/assets_path.dart';

part '../widgets/chatbot/chat_header.dart';
part '../widgets/chatbot/chat_empty_state.dart';
part '../widgets/chatbot/chat_bubble.dart';
part '../widgets/chatbot/chat_typing_indicator.dart';
part '../widgets/chatbot/chat_input_bar.dart';

class ChatBotScreen extends StatelessWidget {
  const ChatBotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ChatBloc>(
      create: (context) =>
          ChatBloc(ChatRepositoryImpl())..add(LoadChatHistoryEvent()),
      child: const _ChatBotView(),
    );
  }
}

class _ChatBotView extends StatefulWidget {
  const _ChatBotView();

  @override
  State<_ChatBotView> createState() => _ChatBotViewState();
}

class _ChatBotViewState extends State<_ChatBotView> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<String> _suggestions = [
    '🐾 Pet vaccination schedule?',
    '🍗 Proper diet for dogs?',
    '💊 Medication dosage for cats?',
    '🏥 Symptoms requiring a vet?',
  ];

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;

    context.read<ChatBloc>().add(SendMessageEvent(text.trim()));
    _inputController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChatBloc, ChatState>(
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: Colors.red,
            ),
          );
        }
        _scrollToBottom();
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF7F4F0),
          body: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            behavior: HitTestBehavior.opaque,
            child: Column(
              children: [
                const ChatHeader(),
                Expanded(
                  child: state.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : state.messages.isEmpty
                      ? _buildEmptyState()
                      : _buildChatList(state),
                ),
                ChatInputBar(
                  controller: _inputController,
                  suggestions: _suggestions,
                  showSuggestions: state.messages.isNotEmpty,
                  onSend: _sendMessage,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return ChatEmptyState(
      suggestions: _suggestions,
      onSuggestionTap: _sendMessage,
    );
  }

  Widget _buildChatList(ChatState state) {
    return ListView.builder(
      controller: _scrollController,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: state.messages.length + (state.isTyping ? 1 : 0),
      itemBuilder: (context, index) {
        if (state.isTyping && index == state.messages.length) {
          return const ChatTypingIndicator();
        }
        return ChatBubble(message: state.messages[index]);
      },
    );
  }
}
