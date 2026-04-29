import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:mv_2634/widgets/common/custom_snackbar.dart';

import '../../../core/theme/theme.dart';
import '../bloc/chat_bloc.dart';
import '../bloc/chat_event.dart';
import '../bloc/chat_state.dart';
import '../data/chat_repository_impl.dart';

import '../widgets/chat_header.dart';
import '../widgets/chat_empty_state.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/chat_typing_indicator.dart';
import '../widgets/chat_input_bar.dart';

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
          0.0,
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
          CustomSnackbar.show(
            context: context,
            message: state.errorMessage!,
            isSuccess: false,
          );
        }
        _scrollToBottom();
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppTheme.backgroundColor,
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
                AnimatedPadding(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: ChatInputBar(
                    controller: _inputController,
                    suggestions: _suggestions,
                    showSuggestions: state.messages.isNotEmpty,
                    onSend: _sendMessage,
                  ),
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
    final horizontalPadding = getValueForScreenType(
      context: context,
      mobile: 16.0,
      tablet: 24.0,
    );
    final verticalPadding = getValueForScreenType(
      context: context,
      mobile: 12.0,
      tablet: 16.0,
    );

    return ListView.builder(
      controller: _scrollController,
      reverse: true,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      itemCount: state.messages.length + (state.isTyping ? 1 : 0),
      itemBuilder: (context, index) {
        if (state.isTyping) {
          if (index == 0) {
            return const ChatTypingIndicator();
          }
          final messageIndex = state.messages.length - index;
          return ChatBubble(message: state.messages[messageIndex]);
        }

        final messageIndex = state.messages.length - 1 - index;
        return ChatBubble(message: state.messages[messageIndex]);
      },
    );
  }
}
