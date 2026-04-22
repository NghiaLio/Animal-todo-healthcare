import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:mv_2634/features/movies/models/moviesPreviews.dart';
import 'package:mv_2634/features/movies/repo/moviesPriviews/moviesRepoImpl.dart';

class MockHttpClient extends Mock implements http.Client {}

void main() {
  late MovieRepoImpl moviesRepo;
  late MockHttpClient mockHttpClient;

  setUpAll(() async {
    // Populate environment variables for testing
    dotenv.loadFromString(envString: '''
API_MOVIE_KEY=test_api_key
BASE_URL_SEARCH_MOVIE=https://api.themoviedb.org/3/search/movie
''');
    registerFallbackValue(Uri());
  });

  setUp(() {
    mockHttpClient = MockHttpClient();
    moviesRepo = MovieRepoImpl(client: mockHttpClient);
  });

  group('MovieRepoImpl', () {
    const tQuery = 'animals';
    const tPage = 1;
    const tJsonResponse = {
      'results': [
        {
          'id': 1,
          'title': 'Test Movie',
          'poster_path': '/path.jpg',
          'vote_average': 8.5,
          'release_date': '2024-01-01',
          'overview': 'Test overview'
        }
      ]
    };

    test('should return a list of movies when searching returns 200', () async {
      // arrange
      when(() => mockHttpClient.get(any())).thenAnswer(
        (_) async => http.Response(json.encode(tJsonResponse), 200),
      );

      // act
      final result = await moviesRepo.searchMovie(tQuery, tPage);

      // assert
      expect(result, isA<List<Movie>>());
      expect(result?.length, 1);
      expect(result?[0].name, 'Test Movie');
      verify(() => mockHttpClient.get(any())).called(1);
    });

    test('should throw an exception when searching returns non-200', () async {
      // arrange
      when(() => mockHttpClient.get(any())).thenAnswer(
        (_) async => http.Response('Error', 404),
      );

      // act & assert
      expect(() => moviesRepo.searchMovie(tQuery, tPage), throwsException);
    });

    test('loadMovies should call searchMovie with "animals"', () async {
      // arrange
      when(() => mockHttpClient.get(any())).thenAnswer(
        (_) async => http.Response(json.encode(tJsonResponse), 200),
      );

      // act
      final result = await moviesRepo.loadMovies(tPage);

      // assert
      expect(result, isA<List<Movie>>());
      verify(() => mockHttpClient.get(any())).called(1);
    });
  });
}
