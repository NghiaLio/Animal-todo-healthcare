import 'package:flutter/material.dart';
import '../../views/Todo/todoScreen.dart';
import '../../../core/theme/theme.dart';

class InfoRowWidget extends StatefulWidget {
  final String label;
  final String value;
  final double screenWidth;
  final TypeScreenTodo typeScreenTodo;
  final TextEditingController? controller;

  const InfoRowWidget({
    super.key,
    required this.label,
    required this.value,
    required this.screenWidth,
    required this.typeScreenTodo,
    this.controller,
  });

  @override
  State<InfoRowWidget> createState() => _InfoRowWidgetState();
}

class _InfoRowWidgetState extends State<InfoRowWidget> {
  late TextEditingController _internalController;
  TextEditingController get _effectiveController =>
      widget.controller ?? _internalController;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TextEditingController(
        text: widget.typeScreenTodo == TypeScreenTodo.add ? '' : widget.value,
      );
    }
  }

  @override
  void didUpdateWidget(covariant InfoRowWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller == null) {
      if (oldWidget.typeScreenTodo == TypeScreenTodo.details &&
          widget.typeScreenTodo == TypeScreenTodo.edit) {
        _internalController.text = widget.value;
      }
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _internalController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isEditable = widget.typeScreenTodo != TypeScreenTodo.details;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 24),
      width: widget.screenWidth * 0.85,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        children: [
          Container(
            width: (widget.screenWidth * 0.85) * 0.35,
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.circular(8.0),
            ),
            alignment: Alignment.center,
            child: Text(
              widget.label,
              style: const TextStyle(
                color: AppTheme.textBlackColor,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              alignment: Alignment.center,
              child: isEditable
                  ? TextField(
                      controller: _effectiveController,
                      style: const TextStyle(
                        color: AppTheme.textBlackColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: Text(
                        widget.value,
                        style: const TextStyle(
                          color: AppTheme.textBlackColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
