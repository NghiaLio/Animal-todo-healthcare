import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../../core/theme/theme.dart';
import '../../bloc/moviesPreviews/moviesState.dart';

class MovieFilterSheet extends StatefulWidget {
  final FilterMovie current;

  const MovieFilterSheet({super.key, required this.current});

  static Future<FilterMovie?> show(
    BuildContext context, {
    required FilterMovie current,
  }) {
    return showModalBottomSheet<FilterMovie>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => MovieFilterSheet(current: current),
    );
  }

  @override
  State<MovieFilterSheet> createState() => _MovieFilterSheetState();
}

class _MovieFilterSheetState extends State<MovieFilterSheet> {
  // Rating
  late RangeValues _ratingRange;
  // Year
  late RangeValues _yearRange;

  static const double _minRatingBound = 0.0;
  static const double _maxRatingBound = 10.0;
  static const double _minYearBound = 1950.0;
  static const double _maxYearBound = 2025.0;

  @override
  void initState() {
    super.initState();
    _ratingRange = RangeValues(
      widget.current.minRating ?? _minRatingBound,
      widget.current.maxRating ?? _maxRatingBound,
    );
    _yearRange = RangeValues(
      (widget.current.minYear ?? 2000).toDouble(),
      (widget.current.maxYear ?? _maxYearBound.toInt()).toDouble(),
    );
  }

  void _reset() {
    setState(() {
      _ratingRange = const RangeValues(_minRatingBound, _maxRatingBound);
      _yearRange = RangeValues(2000, _maxYearBound);
    });
  }

  void _apply() {
    final bool ratingIsDefault =
        _ratingRange.start == _minRatingBound &&
        _ratingRange.end == _maxRatingBound;
    final bool yearIsDefault =
        _yearRange.start == 2000 && _yearRange.end == _maxYearBound;

    final filter = FilterMovie(
      minRating: ratingIsDefault ? null : _ratingRange.start,
      maxRating: ratingIsDefault ? null : _ratingRange.end,
      minYear: yearIsDefault ? null : _yearRange.start.toInt(),
      maxYear: yearIsDefault ? null : _yearRange.end.toInt(),
    );
    Navigator.of(context).pop(filter);
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;

    return DraggableScrollableSheet(
      initialChildSize: isTablet ? 0.45 : 0.5,
      maxChildSize: isTablet ? 0.7 : 0.62,
      minChildSize: isTablet ? 0.4 : 0.42,
      builder: (_, controller) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            _SheetHandle(),
            _SheetHeader(onReset: _reset),
            Expanded(
              child: ListView(
                controller: controller,
                padding: EdgeInsets.symmetric(
                  horizontal: getValueForScreenType(
                    context: context,
                    mobile: 20.0,
                    tablet: 28.0,
                  ),
                ),
                children: [
                  _SectionTitle('Rating'),
                  _RatingSection(
                    range: _ratingRange,
                    onChanged: (v) => setState(() => _ratingRange = v),
                  ),
                  SizedBox(
                    height: getValueForScreenType(
                      context: context,
                      mobile: 20.0,
                      tablet: 28.0,
                    ),
                  ),
                  _SectionTitle('Release Year'),
                  _YearSection(
                    range: _yearRange,
                    min: _minYearBound,
                    max: _maxYearBound,
                    onChanged: (v) => setState(() => _yearRange = v),
                  ),
                ],
              ),
            ),
            _ApplyButton(onApply: _apply),
          ],
        ),
      ),
    );
  }
}

// ── Sub-widgets ────────────────────────────────────────────────────────────

class _SheetHandle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final handleWidth = getValueForScreenType(
      context: context,
      mobile: 40.0,
      tablet: 50.0,
    );
    final handleHeight = getValueForScreenType(
      context: context,
      mobile: 4.0,
      tablet: 5.0,
    );

    return Padding(
      padding: EdgeInsets.only(
        top: getValueForScreenType(
          context: context,
          mobile: 12.0,
          tablet: 16.0,
        ),
        bottom: getValueForScreenType(
          context: context,
          mobile: 4.0,
          tablet: 6.0,
        ),
      ),
      child: Container(
        width: handleWidth,
        height: handleHeight,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}

class _SheetHeader extends StatelessWidget {
  final VoidCallback onReset;
  const _SheetHeader({required this.onReset});

  @override
  Widget build(BuildContext context) {
    final titleFontSize = getValueForScreenType(
      context: context,
      mobile: 18.0,
      tablet: 26.0,
    );
    final resetFontSize = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 20.0,
    );

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: getValueForScreenType(
          context: context,
          mobile: 20.0,
          tablet: 28.0,
        ),
        vertical: getValueForScreenType(
          context: context,
          mobile: 12.0,
          tablet: 16.0,
        ),
      ),
      child: Row(
        children: [
          Text(
            'Filter Movies',
            style:
                Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textBlackColor,
                ) ??
                TextStyle(
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textBlackColor,
                ),
          ),
          const Spacer(),
          TextButton(
            onPressed: onReset,
            child: Text(
              'Reset',
              style:
                  Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF888888),
                    fontWeight: FontWeight.w600,
                    fontSize: resetFontSize,
                  ) ??
                  TextStyle(
                    color: const Color(0xFF888888),
                    fontWeight: FontWeight.w600,
                    fontSize: resetFontSize,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    final sectionFontSize = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 20.0,
    );

    return Padding(
      padding: EdgeInsets.only(
        bottom: getValueForScreenType(
          context: context,
          mobile: 8.0,
          tablet: 12.0,
        ),
      ),
      child: Text(
        title,
        style:
            Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: sectionFontSize,
              fontWeight: FontWeight.w700,
              color: AppTheme.textBlackColor,
            ) ??
            TextStyle(
              fontSize: sectionFontSize,
              fontWeight: FontWeight.w700,
              color: AppTheme.textBlackColor,
            ),
      ),
    );
  }
}

class _RatingSection extends StatelessWidget {
  final RangeValues range;
  final ValueChanged<RangeValues> onChanged;
  const _RatingSection({required this.range, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final iconSize = getValueForScreenType(
      context: context,
      mobile: 20.0,
      tablet: 30.0,
    );
    final spacing = getValueForScreenType(
      context: context,
      mobile: 12.0,
      tablet: 20.0,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _RatingChip(label: '★ ${range.start.toStringAsFixed(1)}'),
            Icon(
              Icons.arrow_forward_rounded,
              size: iconSize,
              color: Colors.grey,
            ),
            _RatingChip(label: '★ ${range.end.toStringAsFixed(1)}'),
          ],
        ),
        SizedBox(height: spacing),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppTheme.primaryColor,
            inactiveTrackColor: const Color(0xFFE0E0E0),
            thumbColor: AppTheme.primaryColor,
            overlayColor: AppTheme.primaryColor.withOpacity(0.12),
            rangeThumbShape: const RoundRangeSliderThumbShape(
              enabledThumbRadius: 10,
            ),
          ),
          child: RangeSlider(
            values: range,
            min: 0,
            max: 10,
            divisions: 20,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class _RatingChip extends StatelessWidget {
  final String label;
  const _RatingChip({required this.label});

  @override
  Widget build(BuildContext context) {
    final chipFontSize = getValueForScreenType(
      context: context,
      mobile: 13.0,
      tablet: 19.0,
    );
    final chipPadding = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 16.0,
    );
    final chipVerticalPadding = getValueForScreenType(
      context: context,
      mobile: 6.0,
      tablet: 8.0,
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: chipPadding,
        vertical: chipVerticalPadding,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E0),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFF5C518), width: 1),
      ),
      child: Text(
        label,
        style:
            Theme.of(context).textTheme.bodySmall?.copyWith(
              color: const Color(0xFFB8860B),
              fontWeight: FontWeight.w700,
              fontSize: chipFontSize,
            ) ??
            TextStyle(
              color: const Color(0xFFB8860B),
              fontWeight: FontWeight.w700,
              fontSize: chipFontSize,
            ),
      ),
    );
  }
}

class _YearSection extends StatelessWidget {
  final RangeValues range;
  final double min;
  final double max;
  final ValueChanged<RangeValues> onChanged;
  const _YearSection({
    required this.range,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = getValueForScreenType(
      context: context,
      mobile: 20.0,
      tablet: 30.0,
    );
    final spacing = getValueForScreenType(
      context: context,
      mobile: 12.0,
      tablet: 16.0,
    );

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _YearChip(label: range.start.toInt().toString()),
            Icon(
              Icons.arrow_forward_rounded,
              size: iconSize,
              color: Colors.grey,
            ),
            _YearChip(label: range.end.toInt().toString()),
          ],
        ),
        SizedBox(height: spacing),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppTheme.primaryColor,
            inactiveTrackColor: const Color(0xFFE0E0E0),
            thumbColor: AppTheme.primaryColor,
            overlayColor: AppTheme.primaryColor.withOpacity(0.12),
            rangeThumbShape: const RoundRangeSliderThumbShape(
              enabledThumbRadius: 10,
            ),
          ),
          child: RangeSlider(
            values: range,
            min: min,
            max: max,
            divisions: (max - min).toInt(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class _YearChip extends StatelessWidget {
  final String label;
  const _YearChip({required this.label});

  @override
  Widget build(BuildContext context) {
    final chipFontSize = getValueForScreenType(
      context: context,
      mobile: 13.0,
      tablet: 18.0,
    );
    final chipPadding = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 16.0,
    );
    final chipVerticalPadding = getValueForScreenType(
      context: context,
      mobile: 6.0,
      tablet: 8.0,
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: chipPadding,
        vertical: chipVerticalPadding,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F7FF),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.4)),
      ),
      child: Text(
        label,
        style:
            Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.w700,
              fontSize: chipFontSize,
            ) ??
            TextStyle(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.w700,
              fontSize: chipFontSize,
            ),
      ),
    );
  }
}

class _ApplyButton extends StatelessWidget {
  final VoidCallback onApply;
  const _ApplyButton({required this.onApply});

  @override
  Widget build(BuildContext context) {
    final buttonHeight = getValueForScreenType(
      context: context,
      mobile: 50.0,
      tablet: 56.0,
    );
    final buttonFontSize = getValueForScreenType(
      context: context,
      mobile: 15.0,
      tablet: 22.0,
    );
    final buttonPadding = getValueForScreenType(
      context: context,
      mobile: 20.0,
      tablet: 28.0,
    );
    final buttonTopPadding = getValueForScreenType(
      context: context,
      mobile: 12.0,
      tablet: 16.0,
    );

    return Container(
      padding: EdgeInsets.fromLTRB(
        buttonPadding,
        buttonTopPadding,
        buttonPadding,
        MediaQuery.of(context).padding.bottom + buttonTopPadding,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: buttonHeight,
        child: ElevatedButton(
          onPressed: onApply,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primaryColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 0,
          ),
          child: Text(
            'Apply Filters',
            style:
                Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: buttonFontSize,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ) ??
                TextStyle(
                  fontSize: buttonFontSize,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
          ),
        ),
      ),
    );
  }
}
