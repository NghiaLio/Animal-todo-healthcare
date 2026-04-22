import 'package:flutter/material.dart';
import '../../../core/constant/assets_path.dart';
import '../../../core/theme/theme.dart';

class ChatEmptyState extends StatelessWidget {
  final List<String> suggestions;
  final void Function(String) onSuggestionTap;

  const ChatEmptyState({
    super.key,
    required this.suggestions,
    required this.onSuggestionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Image.asset(AssetsPath.poster1),
          ),
          const SizedBox(height: 20),
          const Text(
            'Hello! 👋',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppTheme.textBlackColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'I am your AI pet care assistant.\nAsk me anything!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey[600],
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: suggestions
                .map((s) => SuggestionChip(label: s, onTap: onSuggestionTap))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class SuggestionChip extends StatelessWidget {
  final String label;
  final void Function(String) onTap;

  const SuggestionChip({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppTheme.primaryColor.withOpacity(0.4)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppTheme.backgroundButtonColor,
          ),
        ),
      ),
    );
  }
}
