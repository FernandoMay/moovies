import 'package:flutter_test/flutter_test.dart';
import 'package:moovies/models.dart';

void main() {
  group('Tmdb', () {
    final sampleJson = {
      'page': 1,
      'results': [
        {
          'adult': false,
          'backdrop_path': '/path.jpg',
          'genre_ids': [28, 12],
          'id': 123,
          'original_language': 'en',
          'original_title': 'Test Movie',
          'overview': 'A test movie.',
          'popularity': 10.5,
          'poster_path': '/poster.jpg',
          'release_date': '2024-01-15',
          'title': 'Test Movie',
          'video': false,
          'vote_average': 7.5,
          'vote_count': 100,
        }
      ],
      'total_pages': 1,
      'total_results': 1,
    };

    test('fromJson parses correctly', () {
      final tmdb = Tmdb.fromJson(sampleJson);
      expect(tmdb.page, 1);
      expect(tmdb.totalPages, 1);
      expect(tmdb.totalResults, 1);
      expect(tmdb.results.length, 1);
    });

    test('toJson produces correct map', () {
      final tmdb = Tmdb.fromJson(sampleJson);
      final json = tmdb.toJson();
      expect(json['page'], 1);
      expect(json['total_pages'], 1);
      expect(json['total_results'], 1);
      expect(json['results'], isA<List>());
    });

    test('roundtrip preserves data', () {
      final tmdb = Tmdb.fromJson(sampleJson);
      final json = tmdb.toJson();
      final restored = Tmdb.fromJson(json);
      expect(restored.page, tmdb.page);
      expect(restored.totalPages, tmdb.totalPages);
      expect(restored.totalResults, tmdb.totalResults);
      expect(restored.results.length, tmdb.results.length);
    });

    test('tmdbFromJson/tmdbToJson helpers work', () {
      final jsonString = '''
      {
        "page": 1,
        "results": [],
        "total_pages": 0,
        "total_results": 0
      }
      ''';
      final tmdb = tmdbFromJson(jsonString);
      expect(tmdb, isA<Tmdb>());
      final output = tmdbToJson(tmdb);
      expect(output, isA<String>());
    });
  });

  group('Moovie', () {
    final sampleJson = {
      'adult': false,
      'backdrop_path': '/backdrop.jpg',
      'genre_ids': [28, 12],
      'id': 456,
      'original_language': 'en',
      'original_title': 'Action Movie',
      'overview': 'An action-packed movie.',
      'popularity': 85.3,
      'poster_path': '/poster.jpg',
      'release_date': '2025-06-01',
      'title': 'Action Movie',
      'video': false,
      'vote_average': 8.1,
      'vote_count': 500,
      'favorite': true,
    };

    test('fromJson parses correctly', () {
      final movie = Moovie.fromJson(sampleJson);
      expect(movie.id, 456);
      expect(movie.title, 'Action Movie');
      expect(movie.originalTitle, 'Action Movie');
      expect(movie.adult, false);
      expect(movie.video, false);
      expect(movie.popularity, 85.3);
      expect(movie.voteAverage, 8.1);
      expect(movie.voteCount, 500);
      expect(movie.favorite, true);
      expect(movie.originalLanguage, OriginalLanguage.en);
    });

    test('posterPath prepends base URL', () {
      final movie = Moovie.fromJson(sampleJson);
      expect(movie.posterPath, 'https://image.tmdb.org/t/p/w500/poster.jpg');
    });

    test('releaseDate parsed correctly', () {
      final movie = Moovie.fromJson(sampleJson);
      expect(movie.releaseDate.year, 2025);
      expect(movie.releaseDate.month, 6);
      expect(movie.releaseDate.day, 1);
    });

    test('toJson produces correct map', () {
      final movie = Moovie.fromJson(sampleJson);
      final json = movie.toJson();
      expect(json['id'], 456);
      expect(json['title'], 'Action Movie');
      expect(json['adult'], false);
      expect(json['vote_average'], 8.1);
    });

    test('roundtrip preserves data', () {
      final movie = Moovie.fromJson(sampleJson);
      final json = movie.toJson();
      final restored = Moovie.fromJson(json);
      expect(restored.id, movie.id);
      expect(restored.title, movie.title);
      expect(restored.originalTitle, movie.originalTitle);
    });

    test('favorite defaults to false when null', () {
      final json = Map<String, dynamic>.from(sampleJson);
      json.remove('favorite');
      final movie = Moovie.fromJson(json);
      expect(movie.favorite, false);
    });
  });

  group('FMoovie', () {
    final sampleJson = {
      'id': 789,
      'overview': 'A favorite movie.',
      'poster_path': '/fav.jpg',
      'release_year': 2024,
      'title': 'Favorite Movie',
      'favorite': true,
    };

    test('fromJson parses correctly', () {
      final fmovie = FMoovie.fromJson(sampleJson);
      expect(fmovie.id, 789);
      expect(fmovie.title, 'Favorite Movie');
      expect(fmovie.overview, 'A favorite movie.');
      expect(fmovie.releaseYear, 2024);
      expect(fmovie.favorite, true);
    });

    test('toJson produces correct map', () {
      final fmovie = FMoovie.fromJson(sampleJson);
      final json = fmovie.toJson();
      expect(json['id'], 789);
      expect(json['title'], 'Favorite Movie');
      expect(json['release_year'], 2024);
      expect(json['favorite'], true);
    });

    test('roundtrip preserves data', () {
      final fmovie = FMoovie.fromJson(sampleJson);
      final json = fmovie.toJson();
      final restored = FMoovie.fromJson(json);
      expect(restored.id, fmovie.id);
      expect(restored.title, fmovie.title);
      expect(restored.releaseYear, fmovie.releaseYear);
    });
  });

  group('OriginalLanguage', () {
    test('values are defined', () {
      expect(OriginalLanguage.values, contains(OriginalLanguage.en));
      expect(OriginalLanguage.values, contains(OriginalLanguage.es));
    });

    test('reverse mapping works', () {
      expect(originalLanguageValues.reverse[OriginalLanguage.en], 'en');
      expect(originalLanguageValues.reverse[OriginalLanguage.es], 'es');
    });
  });
}
