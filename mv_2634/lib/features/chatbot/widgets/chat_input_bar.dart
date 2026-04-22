import 'package:flutter/material.dart';
import '../../../core/theme/theme.dart';

class ChatInputBar extends StatelessWidget {
  final TextEditingController controller;
  final List<String> suggestions;
  final bool showSuggestions;
  final void Function(String) onSend;

  const ChatInputBar({
    super.key,
    required this.controller,
    required this.suggestions,
    required this.showSuggestions,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showSuggestions)
            InlineSuggestions(suggestions: suggestions, onTap: onSend),
          InputRow(controller: controller, onSend: onSend),
        ],
      ),
    );
  }
}

// ── Inline horizontal suggestion chips ───────────────────────────────────────

class InlineSuggestions extends StatelessWidget {
  final List<String> suggestions;
  final void Function(String) onTap;

  const InlineSuggestions({super.key, required this.suggestions, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        itemCount: suggestions.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => onTap(suggestions[index]),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.primaryColor.withOpacity(0.3),
                ),
              ),
              child: Text(
                suggestions[index],
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.backgroundButtonColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── TextField + Send button row ───────────────────────────────────────────────

class InputRow extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String) onSend;

  const InputRow({super.key, required this.controller, required this.onSend});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 12,
        right: 12,
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom + 10,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              constraints: const BoxConstraints(maxHeight: 120),
              decoration: BoxDecoration(
                color: const Color(0xFFF2EDE8),
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: controller,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppTheme.textBlackColor,
                ),
                decoration: InputDecoration(
                  hintText: 'Ask about your pet...',
                  hintStyle: TextStyle(color: Colors.grey[500], fontSize: 15),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  border: InputBorder.none,
                ),
                onSubmitted: onSend,
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => onSend(controller.text),
            child: Container(
              width: MediaQuery.of(context).size.width * 0.11,
              height: MediaQuery.of(context).size.width * 0.11,
              decoration: const BoxDecoration(
                color: AppTheme.backgroundButtonColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
