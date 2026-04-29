import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mv_2634/widgets/common/custom_back_button.dart';
import 'package:responsive_builder/responsive_builder.dart';

import '../../../core/theme/theme.dart';
import '../bloc/preview/preview_bloc.dart';
import '../bloc/preview/preview_event.dart';
import '../bloc/preview/preview_state.dart';
import '../repo/preview/preview_repository_impl.dart';
import '../widgets/prev/media_error_dialog.dart';
import '../widgets/prev/media_filter_sheet.dart';
import '../widgets/prev/media_grid_card.dart';
import '../widgets/prev/media_list_tile.dart';
import '../widgets/prev/media_search_bar.dart';
import '../widgets/prev/movie_skeleton.dart';
import 'media_detail_screen.dart';

// ── Entry point ──────────────────────────────────────────────────────────────

class MediaPreviewScreen extends StatelessWidget {
  final String? type;
  final String? moodText;
  final int? movieGenreId;
  final int? tvGenreId;
  const MediaPreviewScreen({
    super.key,
    this.type,
    this.moodText,
    this.movieGenreId,
    this.tvGenreId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MoviesBloc(
        movieRepo: MovieRepoImpl(),
        moodMovieGenreId: movieGenreId,
        moodTvGenreId: tvGenreId,
      )..add(MoviesInitEvent()),
      child: _MediaView(
        type: type,
        moodText: moodText,
        movieGenreId: movieGenreId,
        tvGenreId: tvGenreId,
      ),
    );
  }
}

// ── Main View ────────────────────────────────────────────────────────────────

class _MediaView extends StatefulWidget {
  final String? type;
  final String? moodText;
  final int? movieGenreId;
  final int? tvGenreId;
  const _MediaView({
    this.type,
    this.moodText,
    this.movieGenreId,
    this.tvGenreId,
  });

  @override
  State<_MediaView> createState() => _MediaViewState();
}

class _MediaViewState extends State<_MediaView>
    with AutomaticKeepAliveClientMixin {
  final _scrollController = ScrollController();
  bool _isSearching = false;
  bool _errorShown = false;
  String _selectedType = 'Animal Movie';

  @override
  bool get wantKeepAlive => true;
  late bool _isMoodMedia;

  @override
  void initState() {
    super.initState();
    _isMoodMedia = widget.type == 'mood';
    log('Mood movie genre: ${widget.movieGenreId ?? 0}');
    log('Mood tv genre: ${widget.tvGenreId ?? 0}');
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final max = _scrollController.position.maxScrollExtent;
    final current = _scrollController.offset;
    if (current >= max - 200) {
      context.read<MoviesBloc>().add(MoviesLoadMoreEvent());
    }
  }

  void _onSearch(String query) {
    setState(() => _isSearching = query.isNotEmpty);
    context.read<MoviesBloc>().add(MoviesSearchEvent(query));
  }

  void _onClearSearch() {
    setState(() => _isSearching = false);
    context.read<MoviesBloc>().add(MoviesClearSearchEvent());
  }

  Future<void> _onFilterTap(FilterMovie current) async {
    final result = await MediaFilterSheet.show(context, current: current);
    if (result != null && mounted) {
      context.read<MoviesBloc>().add(MoviesUpdateFilterEvent(result));
    }
  }

  void _onRetry() {
    _errorShown = false;
    context.read<MoviesBloc>().add(MoviesRetryEvent());
  }

  void _openMovieDetail(int movieId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            MediaDetailScreen(movieId: movieId, movieType: _selectedType),
      ),
    );
  }

  Widget _buildCustomHeader(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: double.infinity,
      color: AppTheme.primaryColor,
      padding: EdgeInsets.only(
        left: screenWidth * 0.03,
        right: screenWidth * 0.03,
        top: screenHeight * 0.06,
        bottom: 6,
      ),
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _isMoodMedia
              ? Align(
                  alignment: Alignment.centerLeft,
                  child: CustomBackButton(
                    size: getValueForScreenType(
                      context: context,
                      mobile: 36,
                      tablet: 52,
                    ),
                  ),
                )
              : const SizedBox.shrink(),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedType,
              isDense: true,
              alignment: Alignment.center,
              icon: Icon(
                Icons.arrow_drop_down,
                color: Colors.white,
                size: getValueForScreenType(
                  context: context,
                  mobile: 24,
                  tablet: 36,
                ),
              ),
              dropdownColor: AppTheme.primaryColor,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.textWhiteColor,
                fontWeight: FontWeight.w800,
              ),
              borderRadius: BorderRadius.circular(20),
              items: const [
                DropdownMenuItem(
                  value: 'Animal Movie',
                  child: Text('Animal Movie'),
                ),
                DropdownMenuItem(
                  value: 'Animal TVShow',
                  child: Text('Animal TVShow'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedType = value;
                  });
                  context.read<MoviesBloc>().add(MoviesChangeTypeEvent(value));
                  log('Selected Type: $value');
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: AppTheme.secondBackgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCustomHeader(context),
          _isMoodMedia
              ? _TextMoodView(moodText: widget.moodText)
              : const SizedBox.shrink(),
          // ── Search + Filter bar ──
          _isMoodMedia
              ? const SizedBox.shrink()
              : BlocBuilder<MoviesBloc, MoviesState>(
                  buildWhen: (p, c) =>
                      (p is MoviesLoaded) != (c is MoviesLoaded) ||
                      (c is MoviesLoaded &&
                          p is MoviesLoaded &&
                          p.activeFilter != c.activeFilter),
                  builder: (ctx, state) {
                    final filter = state is MoviesLoaded
                        ? state.activeFilter
                        : const FilterMovie();
                    return MediaSearchBar(
                      isSearching: _isSearching,
                      hasActiveFilter: filter.isActive,
                      onSearch: _onSearch,
                      onClear: _onClearSearch,
                      onFilterTap: () => _onFilterTap(filter),
                    );
                  },
                ),
          // ── Active filter chips ──
          _isMoodMedia
              ? const SizedBox.shrink()
              : BlocBuilder<MoviesBloc, MoviesState>(
                  buildWhen: (p, c) =>
                      p is MoviesLoaded &&
                      c is MoviesLoaded &&
                      p.activeFilter != c.activeFilter,
                  builder: (ctx, state) {
                    if (state is! MoviesLoaded ||
                        !state.activeFilter.isActive) {
                      return const SizedBox.shrink();
                    }
                    return _ActiveFilterChips(
                      filter: state.activeFilter,
                      onClear: () =>
                          ctx.read<MoviesBloc>().add(MoviesClearFilterEvent()),
                    );
                  },
                ),
          // ── Body content ──
          Expanded(
            child: BlocConsumer<MoviesBloc, MoviesState>(
              listenWhen: (p, c) => c is MoviesError,
              buildWhen: (p, c) {
                if (p.runtimeType != c.runtimeType) return true;
                if (p is MoviesLoaded && c is MoviesLoaded) {
                  return p.movies != c.movies ||
                      p.isLoadingMore != c.isLoadingMore ||
                      p.hasReachedMax != c.hasReachedMax;
                }
                return false;
              },
              listener: (ctx, state) {
                if (state is MoviesError && !_errorShown) {
                  _errorShown = true;
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) {
                      MediaErrorDialog.show(
                        ctx,
                        message: state.message,
                        onRetry: _onRetry,
                      ).then((_) => _errorShown = false);
                    }
                  });
                }
              },
              builder: (ctx, state) {
                if (state is MoviesLoading || state is MoviesInitial) {
                  return _isSearching
                      ? const MovieListTileSkeleton()
                      : const MediaSkeleton();
                }
                if (state is MoviesError) {
                  return _EmptyState(
                    icon: Icons.wifi_off_rounded,
                    message: state.message,
                    onRetry: _onRetry,
                  );
                }
                if (state is MoviesLoaded) {
                  if (state.movies.isEmpty) {
                    return _EmptyState(
                      icon: Icons.movie_filter_rounded,
                      message: _isSearching
                          ? 'No movies found for your search.'
                          : 'No movies match the current filter.',
                      onRetry: null,
                    );
                  }
                  return _isSearching
                      ? _SearchListView(
                          movies: state.movies,
                          isLoadingMore: state.isLoadingMore,
                          scrollController: _scrollController,
                          onMovieTap: _openMovieDetail,
                        )
                      : _GridMediaView(
                          movies: state.movies,
                          isLoadingMore: state.isLoadingMore,
                          hasReachedMax: state.hasReachedMax,
                          scrollController: _scrollController,
                          onMovieTap: _openMovieDetail,
                        );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ── Grid view (discover mode) ────────────────────────────────────────────────

class _GridMediaView extends StatelessWidget {
  final List movies;
  final bool isLoadingMore;
  final bool hasReachedMax;
  final ScrollController scrollController;
  final ValueChanged<int> onMovieTap;

  const _GridMediaView({
    required this.movies,
    required this.isLoadingMore,
    required this.hasReachedMax,
    required this.scrollController,
    required this.onMovieTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth >= 1200
        ? 6
        : screenWidth >= 900
        ? 5
        : screenWidth >= 600
        ? 4
        : 3;

    return CustomScrollView(
      controller: scrollController,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (ctx, i) => MediaGridCard(
                movie: movies[i],
                onTap: () => onMovieTap(movies[i].id),
              ),
              childCount: movies.length,
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.58,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: _LoadMoreIndicator(
            isLoading: isLoadingMore,
            hasReachedMax: hasReachedMax,
          ),
        ),
      ],
    );
  }
}

// ── List view (search mode) ──────────────────────────────────────────────────

class _SearchListView extends StatelessWidget {
  final List movies;
  final bool isLoadingMore;
  final ScrollController scrollController;
  final ValueChanged<int> onMovieTap;

  const _SearchListView({
    required this.movies,
    required this.isLoadingMore,
    required this.scrollController,
    required this.onMovieTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: scrollController,
      padding: const EdgeInsets.only(top: 4, bottom: 20),
      itemCount: movies.length + (isLoadingMore ? 1 : 0),
      separatorBuilder: (ctx, i) {
        if (i >= movies.length - 1) return const SizedBox.shrink();
        return const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Divider(height: 1, thickness: 0.8, color: Color(0x1A000000)),
        );
      },
      itemBuilder: (ctx, i) {
        if (i == movies.length) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: AppTheme.primaryColor,
              ),
            ),
          );
        }
        return MediaListTile(
          movie: movies[i],
          onTap: () => onMovieTap(movies[i].id),
        );
      },
    );
  }
}

// ── Load more indicator ──────────────────────────────────────────────────────

class _LoadMoreIndicator extends StatelessWidget {
  final bool isLoading;
  final bool hasReachedMax;

  const _LoadMoreIndicator({
    required this.isLoading,
    required this.hasReachedMax,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: AppTheme.primaryColor,
          ),
        ),
      );
    }
    if (hasReachedMax) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: Text(
            '— End of results —',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFFAAAAAA),
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      );
    }
    return const SizedBox(height: 20);
  }
}

// ── Active filter chips ──────────────────────────────────────────────────────

class _ActiveFilterChips extends StatelessWidget {
  final FilterMovie filter;
  final VoidCallback onClear;

  const _ActiveFilterChips({required this.filter, required this.onClear});

  @override
  Widget build(BuildContext context) {
    final chips = <Widget>[];

    if (filter.minRating != null || filter.maxRating != null) {
      final min = filter.minRating?.toStringAsFixed(1) ?? '0.0';
      final max = filter.maxRating?.toStringAsFixed(1) ?? '10.0';
      chips.add(
        _Chip(label: 'Rating $min-$max', color: const Color(0xFFF5C518)),
      );
    }
    if (filter.minYear != null || filter.maxYear != null) {
      final min = filter.minYear?.toString() ?? '1950';
      final max = filter.maxYear?.toString() ?? '2025';
      chips.add(_Chip(label: 'Year $min-$max', color: AppTheme.primaryColor));
    }

    if (chips.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          ...chips,
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onClear,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.close_rounded,
                    size: getValueForScreenType(
                      context: context,
                      mobile: 14.0,
                      tablet: 18.0,
                    ),
                    color: Color(0xFFE53935),
                  ),
                  SizedBox(width: 2),
                  Text(
                    'Clear',
                    style: TextStyle(
                      color: Color(0xFFE53935),
                      fontSize: getValueForScreenType(
                        context: context,
                        mobile: 12.0,
                        tablet: 18.0,
                      ),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final Color color;
  const _Chip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.35)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color == const Color(0xFFF5C518)
              ? const Color(0xFFB8860B)
              : color,
          fontSize: getValueForScreenType(
            context: context,
            mobile: 12.0,
            tablet: 18.0,
          ),
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

// ── Empty / error state ──────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  final VoidCallback? onRetry;

  const _EmptyState({
    required this.icon,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(icon, size: 38, color: Colors.grey[400]),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: getValueForScreenType(
                  context: context,
                  mobile: 14.0,
                  tablet: 18.0,
                ),
                color: Color(0xFF888888),
                height: 1.5,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: Text(
                  'Retry',
                  style: TextStyle(
                    fontSize: getValueForScreenType(
                      context: context,
                      mobile: 14.0,
                      tablet: 18.0,
                    ),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TextMoodView extends StatelessWidget {
  final String? moodText;
  const _TextMoodView({super.key, this.moodText});

  @override
  Widget build(BuildContext context) {
    final displayText = (moodText ?? '').trim().isNotEmpty
        ? moodText!
        : 'This is the mood media preview screen.';
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Text(
        '$displayText. Let\'s watch something that matches this vibe!',
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AppTheme.backgroundButtonColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
