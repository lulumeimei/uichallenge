import 'package:uichallenge/features/booking_detail/data/datasources/local/booking_local_data_source.dart';
import 'package:uichallenge/features/booking_detail/data/datasources/remote/booking_remote_data_source.dart';
import 'package:uichallenge/features/booking_detail/data/models/booking_detail_model.dart';
import 'package:uichallenge/features/booking_detail/data/repositories/booking_repository_impl.dart';
import 'package:uichallenge/features/booking_detail/domain/entities/booking_detail.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRemote extends Mock implements IBookingRemoteDataSource {}

class MockLocal extends Mock implements IBookingLocalDataSource {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      BookingDetailModel(
        serviceName: 'fallback',
        durationMinutes: 0,
        dateTime: DateTime(2000, 1, 1),
        location: 'x',
        address: 'y',
      ),
    );
  });
  late MockRemote remote;
  late MockLocal local;
  late BookingRepositoryImpl repository;

  final fixedDate = DateTime(2032, 2, 2, 2, 2, 2);
  BookingDetailModel makeModel() => BookingDetailModel(
    serviceName: 'S',
    durationMinutes: 30,
    dateTime: fixedDate,
    location: 'L',
    address: 'A',
  );

  setUp(() {
    remote = MockRemote();
    local = MockLocal();
    repository = BookingRepositoryImpl(remote: remote, local: local);
  });

  group('getBooking', () {
    test('returns cached value when available and skips remote', () async {
      final cached = makeModel();
      when(() => local.getBooking()).thenAnswer((_) async => cached);

      final result = await repository.getBooking();

      expect(result, cached.toEntity());
      verify(() => local.getBooking()).called(1);
      verifyNever(() => remote.getBooking());
    });

    test(
      'fetches remote, caches it, and returns entity when no cache',
      () async {
        final response = makeModel();
        when(() => local.getBooking()).thenAnswer((_) async => null);
        when(() => remote.getBooking()).thenAnswer((_) async => response);
        when(() => local.cacheBooking(response)).thenAnswer((_) async {});

        final result = await repository.getBooking();

        expect(result, response.toEntity());
        verifyInOrder([
          () => local.getBooking(),
          () => remote.getBooking(),
          () => local.cacheBooking(response),
        ]);
        verifyNoMoreInteractions(remote);
      },
    );

    test('falls back to local cache when remote fails', () async {
      final cached = makeModel();
      var call = 0;
      when(() => local.getBooking()).thenAnswer((_) async {
        call += 1;
        return call == 1 ? null : cached;
      });
      when(() => remote.getBooking()).thenThrow(Exception('net'));

      final result = await repository.getBooking();

      expect(result, cached.toEntity());
      verify(() => local.getBooking()).called(2);
      verify(() => remote.getBooking()).called(1);
    });

    test('rethrows when neither remote nor local has data', () async {
      when(() => local.getBooking()).thenAnswer((_) async => null);
      when(
        () => remote.getBooking(),
      ).thenAnswer((_) => Future.error(Exception('net')));

      expect(repository.getBooking(), throwsA(isA<Exception>()));
      // No call verification to keep this test resilient to implementation details
    });
  });

  group('updateBooking', () {
    test('sends to remote then caches locally', () async {
      final entity = BookingDetail(
        serviceName: 'X',
        durationMinutes: 45,
        dateTime: fixedDate,
        location: 'Loc',
        address: 'Addr',
      );
      // Capture the model passed to remote/cache to assert equality
      late BookingDetailModel captured;
      when(() => remote.updateBooking(any())).thenAnswer((invocation) async {
        captured = invocation.positionalArguments.first as BookingDetailModel;
      });
      when(() => local.cacheBooking(any())).thenAnswer((invocation) async {
        final model =
            invocation.positionalArguments.first as BookingDetailModel;
        expect(model.serviceName, entity.serviceName);
        expect(model.durationMinutes, entity.durationMinutes);
        expect(model.dateTime, entity.dateTime);
        expect(model.location, entity.location);
        expect(model.address, entity.address);
      });

      await repository.updateBooking(entity);

      // Verify order and captured model
      verifyInOrder([
        () => remote.updateBooking(any(that: isA<BookingDetailModel>())),
        () => local.cacheBooking(any(that: isA<BookingDetailModel>())),
      ]);
      expect(captured.toEntity(), entity);
    });
  });
}
