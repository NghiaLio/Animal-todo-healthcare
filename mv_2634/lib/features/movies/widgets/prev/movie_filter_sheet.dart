import 'package:flutter/material.dart';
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
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      maxChildSize: 0.62,
      minChildSize: 0.42,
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
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _SectionTitle('Rating'),
                  _RatingSection(
                    range: _ratingRange,
                    onChanged: (v) => setState(() => _ratingRange = v),
                  ),
                  const SizedBox(height: 20),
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
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Container(
        width: 40,
        height: 4,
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          const Text(
            'Filter Movies',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppTheme.textBlackColor,
            ),
          ),
          const Spacer(),
          TextButton(
            onPressed: onReset,
            child: const Text(
              'Reset',
              style: TextStyle(
                color: Color(0xFF888888),
                fontWeight: FontWeight.w600,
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _RatingChip(label: '★ ${range.start.toStringAsFixed(1)}'),
            const Icon(
              Icons.arrow_forward_rounded,
              size: 14,
              color: Colors.grey,
            ),
            _RatingChip(label: '★ ${range.end.toStringAsFixed(1)}'),
          ],
        ),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E0),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFF5C518), width: 1),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFFB8860B),
          fontWeight: FontWeight.w700,
          fontSize: 13,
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
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _YearChip(label: range.start.toInt().toString()),
            const Icon(
              Icons.arrow_forward_rounded,
              size: 14,
              color: Colors.grey,
            ),
            _YearChip(label: range.end.toInt().toString()),
          ],
        ),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F7FF),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: AppTheme.primaryColor,
          fontWeight: FontWeight.w700,
          fontSize: 13,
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
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).padding.bottom + 12,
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
        height: 50,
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
          child: const Text(
            'Apply Filters',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
