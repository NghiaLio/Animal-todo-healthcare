import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mv_2634/widgets/common/custom_snackbar.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constant/variable_environment.dart';
import '../../../core/theme/theme.dart';
import '../../../widgets/common/app_top_bar.dart';
import '../bloc/detail/detail_bloc.dart';
import '../bloc/detail/detail_event.dart';
import '../bloc/detail/detail_state.dart';
import '../widgets/common/media_poster.dart';
import '../widgets/detail/media_detail_header_section.dart';
import '../widgets/detail/media_detail_state_widgets.dart';
import '../widgets/detail/media_detail_tab_section.dart';
import '../widgets/detail/similar_media_card.dart';

class MediaDetailScreen extends StatefulWidget {
  final int movieId;
  final String movieType;

  const MediaDetailScreen({
    super.key,
    required this.movieId,
    required this.movieType,
  });

  @override
  State<MediaDetailScreen> createState() => _MovieDetailState();
}

class _MovieDetailState extends State<MediaDetailScreen> {
  int _selectedTab = 0;

  void _playTrailer(String videoKey) async {
    final youtubeUrl = VariableEnvironment.baseUrlYoutube;
    final url = Uri.parse('$youtubeUrl$videoKey');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        CustomSnackbar.show(
          context: context,
          message: 'Could not launch trailer.',
          isSuccess: false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          MovieDetailBloc()
            ..add(MovieDetailsLoadRequested(widget.movieId, widget.movieType)),
      child: Scaffold(
        backgroundColor: AppTheme.secondBackgroundColor,
        body: Column(
          children: [
            AppTopBar(
              title: widget.movieType == 'Animal Movie'
                  ? 'Movie Detail'
                  : 'TV Detail',
              leadingSlotFactor: getValueForScreenType(
                context: context,
                mobile: 0.09,
                tablet: 0.07,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<MovieDetailBloc, MovieDetailsState>(
                buildWhen: (previous, current) =>
                    previous.props != current.props,
                builder: (context, state) {
                  if (state is MovieDetailsLoading ||
                      state is MovieDetailsInitial) {
                    return const MediaDetailLoadingView();
                  }

                  if (state is MovieDetailsError) {
                    return MovieDetailErrorView(
                      message: state.message,
                      onRetry: () {
                        context.read<MovieDetailBloc>().add(
                          MovieDetailsLoadRequested(
                            widget.movieId,
                            widget.movieType,
                          ),
                        );
                      },
                    );
                  }

                  if (state is! MovieDetailsLoaded) {
                    return const SizedBox.shrink();
                  }

                  final detail = state.movieDetail;
                  final posterUrl =
                      detail.posterPath == null || detail.posterPath!.isEmpty
                      ? ''
                      : '${VariableEnvironment.baseUrlImage}${detail.posterPath}';
                  final backdropUrl =
                      detail.backdropPath == null ||
                          detail.backdropPath!.isEmpty
                      ? posterUrl // fallback to poster if backdrop is missing
                      : '${VariableEnvironment.baseUrlImage}${detail.backdropPath}';
                  final year = widget.movieType == 'Animal Movie'
                      ? (detail.releaseDate != null &&
                              detail.releaseDate!.length >= 4
                          ? detail.releaseDate!.substring(0, 4)
                          : 'N/A')
                      : '';
                  final runtime = widget.movieType == 'Animal Movie'
                      ? detail.getTotalRuntime()
                      : 118;
                  final genresText = detail.genres.isEmpty
                      ? 'Unknown'
                      : detail.getGenres();

                  return CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: MediaDetailHeaderSection(
                          posterUrl: posterUrl,
                          backdropUrl: backdropUrl,
                          title: detail.name,
                          year: year,
                          runtime: runtime,
                          genresText: genresText,
                          hasTrailer:
                              detail.keyVideo != null &&
                              detail.keyVideo!.isNotEmpty,
                          onPlayTrailer: () {
                            if (detail.keyVideo == null ||
                                detail.keyVideo!.isEmpty) {
                              CustomSnackbar.show(
                                context: context,
                                message: 'Trailer is not available.',
                                isSuccess: false,
                              );
                              return;
                            }
                            _playTrailer(detail.keyVideo!);
                          },
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                          child: MediaDetailTabSection(
                            selectedTab: _selectedTab,
                            onChanged: (value) =>
                                setState(() => _selectedTab = value),
                          ),
                        ),
                      ),
                      if (_selectedTab == 0)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(32, 14, 16, 28),
                            child: Text(
                              detail.overview.isEmpty
                                  ? 'No description available.'
                                  : detail.overview,
                              style: TextStyle(
                                color: AppTheme.backgroundButtonColor,
                                fontSize: getValueForScreenType(
                                  context: context,
                                  mobile: 13.0,
                                  tablet: 20.0,
                                ),
                                height: 1.45,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      if (_selectedTab == 1)
                        if (detail.creditCast.isEmpty)
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(32, 16, 16, 28),
                              child: Text(
                                'Cast information is not available.',
                                style: TextStyle(
                                  color: AppTheme.backgroundButtonColor,
                                  fontSize: getValueForScreenType(
                                    context: context,
                                    mobile: 13.0,
                                    tablet: 18.0,
                                  ),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          )
                        else
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                            sliver: SliverGrid(
                              delegate: SliverChildBuilderDelegate((
                                context,
                                index,
                              ) {
                                final cast = detail.creditCast[index];
                                final profileUrl = cast.profilePath.isEmpty
                                    ? ''
                                    : '${VariableEnvironment.baseUrlImage}${cast.profilePath}';
                                return _CastCard(
                                  name: cast.name,
                                  profileUrl: profileUrl,
                                );
                              }, childCount: detail.creditCast.length),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: getValueForScreenType(
                                      context: context,
                                      mobile: 4,
                                      tablet: 6,
                                    ),
                                    crossAxisSpacing: getValueForScreenType(
                                      context: context,
                                      mobile: 12.0,
                                      tablet: 16.0,
                                    ),
                                    mainAxisSpacing: getValueForScreenType(
                                      context: context,
                                      mobile: 16.0,
                                      tablet: 20.0,
                                    ),
                                    childAspectRatio: 0.68,
                                  ),
                            ),
                          ),
                      if (_selectedTab == 2) ...[
                        if (state.similarMovies.isEmpty)
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(16, 6, 16, 28),
                              child: Text(
                                'No similar movies found.',
                                style: TextStyle(
                                  color: Color(0xFF7F7162),
                                  fontSize: getValueForScreenType(
                                    context: context,
                                    mobile: 13.0,
                                    tablet: 18.0,
                                  ),
                                ),
                              ),
                            ),
                          )
                        else
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(0, 18, 16, 10),
                              child: SizedBox(
                                height: getValueForScreenType(
                                  context: context,
                                  mobile: 250.0,
                                  tablet: 350.0,
                                ),
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    0,
                                    16,
                                    28,
                                  ),
                                  itemCount: state.similarMovies.length,
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(width: 12.0),
                                  itemBuilder: (context, index) {
                                    final movie = state.similarMovies[index];
                                    return SimilarMovieCard(
                                      movie: movie,
                                      onTap: () {
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (_) => MediaDetailScreen(
                                              movieId: movie.id,
                                              movieType: widget.movieType,
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                      ],
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CastCard extends StatelessWidget {
  final String name;
  final String profileUrl;

  const _CastCard({required this.name, required this.profileUrl});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.maxWidth;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: size,
              height: size,
              child: MediaPoster(
                imageUrl: profileUrl,
                borderRadius: size / 2,
                placeholderIconSize: size * 0.35,
                placeholderColor: const Color(0xFFE0E0E0),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: getValueForScreenType(
                  context: context,
                  mobile: 11,
                  tablet: 17,
                ),
                fontWeight: FontWeight.w600,
                color: AppTheme.textBlackColor,
                height: 1.1,
              ),
            ),
          ],
        );
      },
    );
  }
}
