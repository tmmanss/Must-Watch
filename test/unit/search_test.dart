import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:what_to_watch/data/models/extensions/search_extensions.dart';
import 'package:what_to_watch/data/models/search_model/search_model.dart';
import 'package:what_to_watch/domain/repositories/search_repository.dart';
import 'package:what_to_watch/presentation/viewmodels/search_viewmodel.dart';
import 'package:what_to_watch/domain/entities/genre_map.dart';

class MockSearchRepository extends Mock implements SearchRepository {}

void main() {
  late SearchViewModel vm;
  late MockSearchRepository mockRepo;

  setUp(() {
    mockRepo = MockSearchRepository();
    vm = SearchViewModel(mockRepo);
  });

  group('SearchViewModel', () {
    final mockResults = [
      const SearchModel(
        id: 1,
        title: 'Action Movie',
        mediaType: 'movie',
        genreIds: [28],
      ),
      const SearchModel(
        id: 2,
        name: 'Comedy TV',
        mediaType: 'tv',
        genreIds: [35],
      ),
      const SearchModel(
        id: 3,
        title: 'Drama Movie',
        mediaType: 'movie',
        genreIds: [18],
      ),
    ];

    test('search empty query returns empty list', () async {
      vm.stream.listen(expectAsync1((results) {
        expect(results, isEmpty);
      }));
      
      await vm.search('');
      
      verifyNever(() => mockRepo.searchMulti(any()));
    });

    test('search valid query calls repository and emits results', () async {
      when(() => mockRepo.searchMulti('test'))
          .thenAnswer((_) async => mockResults);

      vm.stream.listen(expectAsync1((results) {
        expect(results, equals(mockResults));
      }));

      await vm.search('test');

      verify(() => mockRepo.searchMulti('test')).called(1);
    });

    test('search failure emits error via stream', () async {
      when(() => mockRepo.searchMulti('error'))
          .thenThrow(Exception('API error'));

      // The listener handles the error
      vm.stream.listen(
        (data) => fail('Should not emit data'),
        onError: expectAsync1((error) {
          expect(error, 'Error loading data');
        }),
      );

      await vm.search('error');
    });

    group('Filtering logic', () {
      test('applyFilter by mediaType (movie)', () {
        final filtered = vm.applyFilter(mockResults, 'movie', 'all');
        
        expect(filtered.length, 2);
        expect(filtered.every((e) => e.mediaType == 'movie'), isTrue);
      });

      test('applyFilter by mediaType (tv)', () {
        final filtered = vm.applyFilter(mockResults, 'tv', 'all');
        
        expect(filtered.length, 1);
        expect(filtered.first.name, 'Comedy TV');
      });

      test('applyFilter by genre (Action)', () {
        final filtered = vm.applyFilter(mockResults, 'all', 'Action');
        
        expect(filtered.length, 1);
        expect(filtered.first.displayTitle, 'Action Movie');
      });

      test('applyFilter by genre (Comedy)', () {
        final filtered = vm.applyFilter(mockResults, 'all', 'Comedy');
        
        expect(filtered.length, 1);
        expect(filtered.first.displayTitle, 'Comedy TV');
      });

      test('applyFilter by both mediaType and genre', () {
        // Comedy and Movie -> no results
        final filtered1 = vm.applyFilter(mockResults, 'movie', 'Comedy');
        expect(filtered1, isEmpty);

        // Action and Movie -> 1 result
        final filtered2 = vm.applyFilter(mockResults, 'movie', 'Action');
        expect(filtered2.length, 1);
        expect(filtered2.first.displayTitle, 'Action Movie');
      });
    });
  });
}
