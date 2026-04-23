import 'dart:async';

import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../../core/theme/theme.dart';

class MovieSearchBar extends StatefulWidget {
  final bool isSearching;
  final bool hasActiveFilter;
  final ValueChanged<String> onSearch;
  final VoidCallback onClear;
  final VoidCallback onFilterTap;

  const MovieSearchBar({
    super.key,
    required this.isSearching,
    required this.hasActiveFilter,
    required this.onSearch,
    required this.onClear,
    required this.onFilterTap,
  });

  @override
  State<MovieSearchBar> createState() => _MovieSearchBarState();
}

class _MovieSearchBarState extends State<MovieSearchBar> {
  late final TextEditingController _controller;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onSubmit(String v) {
    final q = v.trim();
    if (q.isEmpty) {
      widget.onClear();
    } else {
      widget.onSearch(q);
    }
  }

  void _onClear() {
    _debounce?.cancel();
    _controller.clear();
    widget.onClear();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      _onSubmit(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final controlSize = getValueForScreenType(
      context: context,
      mobile: (screenWidth * 0.115).clamp(42.0, 50.0),
      tablet: 56.0,
    );
    final inputTextStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: getValueForScreenType(
            context: context,
            mobile: 14.0,
            tablet: 20.0,
          ),
        ) ??
        const TextStyle(fontSize: 14);
    final hintTextStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: const Color(0xFFAAAAAA),
          fontSize: getValueForScreenType(
            context: context,
            mobile: 14.0,
            tablet: 18.0,
          ),
        ) ??
        const TextStyle(color: Color(0xFFAAAAAA), fontSize: 14);
    final iconSize = getValueForScreenType(
      context: context,
      mobile: 20.0,
      tablet: 28.0,
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        getValueForScreenType(
          context: context,
          mobile: 12,
          tablet: 16,
        ).toDouble(),
        getValueForScreenType(
          context: context,
          mobile: 10,
          tablet: 12,
        ).toDouble(),
        getValueForScreenType(
          context: context,
          mobile: 12,
          tablet: 16,
        ).toDouble(),
        getValueForScreenType(
          context: context,
          mobile: 4,
          tablet: 8,
        ).toDouble(),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: controlSize,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _controller,
                textInputAction: TextInputAction.search,
                onChanged: _onChanged,
                onSubmitted: (value) {
                  _debounce?.cancel();
                  _onSubmit(value);
                },
                style: inputTextStyle,
                decoration: InputDecoration(
                  hintText: 'Search movies…',
                  hintStyle: hintTextStyle,
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: const Color(0xFFAAAAAA),
                    size: iconSize,
                  ),
                  suffixIcon: widget.isSearching
                      ? IconButton(
                          icon: Icon(
                            Icons.close_rounded,
                            size: iconSize,
                            color: const Color(0xFF888888),
                          ),
                          onPressed: _onClear,
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: getValueForScreenType(
                      context: context,
                      mobile: 12.0,
                      tablet: 14.0,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: getValueForScreenType(
              context: context,
              mobile: 8.0,
              tablet: 12.0,
            ),
          ),
          _FilterButton(
            isActive: widget.hasActiveFilter,
            onTap: widget.onFilterTap,
            size: controlSize,
          ),
        ],
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  final bool isActive;
  final VoidCallback onTap;
  final double size;
  const _FilterButton({
    required this.isActive,
    required this.onTap,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: isActive ? AppTheme.primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.tune_rounded,
              size: getValueForScreenType(
                context: context,
                mobile: 22,
                tablet: 30,
              ),
              color: isActive ? Colors.white : const Color(0xFF555555),
            ),
            if (isActive)
              Positioned(
                top: size * 0.18,
                right: size * 0.18,
                child: Container(
                  width: size * 0.18,
                  height: size * 0.18,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF5C518),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
