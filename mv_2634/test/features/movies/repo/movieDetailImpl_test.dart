import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:mv_2634/features/movies/models/moviesDetails.dart';
import 'package:mv_2634/features/movies/models/moviesPreviews.dart';
import 'package:mv_2634/features/movies/repo/moviesDetail/movieDetailImpl.dart';

class MockHttpClient extends Mock implements http.Client {}

void main() {
  late MovieDetailImpl movieDetailRepo;
  late MockHttpClient mockHttpClient;

  setUpAll(() async {
    dotenv.loadFromString(envString: '''
API_MOVIE_KEY=test_api_key
BASE_URL_GET_MOVIE_DETAIL=https://api.themoviedb.org/3/movie
BASE_URL_GET_MOVIE_SIMILAR=https://api.themoviedb.org/3/movie
BASE_URL_GET_MOVIE_VIDEO_TRAILER=https://api.themoviedb.org/3/movie
BASE_URL_YOUTUBE=https://www.youtube.com/watch?v=
''');
    registerFallbackValue(Uri());
  });

  setUp(() {
    mockHttpClient = MockHttpClient();
    movieDetailRepo = MovieDetailImpl(client: mockHttpClient);
  });

  group('MovieDetailImpl', () {
    const tId = 123;
    const tPage = 1;

    group('getMovieDetail', () {
      final tMovieDetailJson = {
        'id': 123,
        'title': 'Test Movie Detail',
        'overview': 'Detail overview',
        'poster_path': '/detail.jpg',
        'release_date': '2024-01-01',
        'runtime': 120,
        'original_language': 'en',
        'genres': [{'name': 'Action'}]
      };

      test('should return MovieDetail when the call is successful', () async {
        // arrange
        when(() => mockHttpClient.get(any())).thenAnswer(
          (_) async => http.Response(json.encode(tMovieDetailJson), 200),
        );

        // act
        final result = await movieDetailRepo.getMovieDetail(tId);

        // assert
        expect(result, isA<MovieDetail>());
        expect(result?.id, tId);
        expect(result?.name, 'Test Movie Detail');
      });

      test('should throw an exception when the call fails', () async {
        // arrange
        when(() => mockHttpClient.get(any())).thenAnswer(
          (_) async => http.Response('Error', 404),
        );

        // act & assert
        expect(() => movieDetailRepo.getMovieDetail(tId), throwsException);
      });
    });

    group('getSimilarMovies', () {
      final tSimilarMoviesJson = {
        'results': [
          {
            'id': 456,
            'title': 'Similar Movie',
            'poster_path': '/similar.jpg',
            'vote_average': 7.0,
            'release_date': '2024-01-02',
            'overview': 'Similar overview'
          }
        ]
      };

      test('should return list of movies when the call is successful', () async {
        // arrange
        when(() => mockHttpClient.get(any())).thenAnswer(
          (_) async => http.Response(json.encode(tSimilarMoviesJson), 200),
        );

        // act
        final result = await movieDetailRepo.getSimilarMovies(tId, tPage);

        // assert
        expect(result, isA<List<Movie>>());
        expect(result?.length, 1);
        expect(result?[0].name, 'Similar Movie');
      });

      test('should throw an exception when the call fails', () async {
        // arrange
        when(() => mockHttpClient.get(any())).thenAnswer(
          (_) async => http.Response('Error', 404),
        );

        // act & assert
        expect(() => movieDetailRepo.getSimilarMovies(tId, tPage), throwsException);
      });
    });

    group('getMovieVideoTrailer', () {
      final tVideosJson = {
        'results': [
          {'type': 'Trailer', 'site': 'YouTube', 'key': 'test_key'},
          {'type': 'Teaser', 'site': 'YouTube', 'key': 'teaser_key'}
        ]
      };

      test('should return trailer key when the call is successful and trailer exists', () async {
        // arrange
        when(() => mockHttpClient.get(any())).thenAnswer(
          (_) async => http.Response(json.encode(tVideosJson), 200),
        );

        // act
        final result = await movieDetailRepo.getMovieVideoTrailer(tId);

        // assert
        expect(result, 'test_key');
      });

      test('should return null when trailer does not exist', () async {
        // arrange
        when(() => mockHttpClient.get(any())).thenAnswer(
          (_) async => http.Response(json.encode({'results': []}), 200),
        );

        // act
        final result = await movieDetailRepo.getMovieVideoTrailer(tId);

        // assert
        expect(result, isNull);
      });

      test('should throw an exception when the call fails', () async {
        // arrange
        when(() => mockHttpClient.get(any())).thenAnswer(
          (_) async => http.Response('Error', 404),
        );

        // act & assert
        expect(() => movieDetailRepo.getMovieVideoTrailer(tId), throwsException);
      });
    });
  });
}
