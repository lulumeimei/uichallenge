import 'package:uichallenge/features/booking_detail/domain/entities/booking_detail.dart';
import 'package:uichallenge/features/booking_detail/domain/usecases/get_booking_detail.dart';
import 'package:uichallenge/features/booking_detail/domain/usecases/update_booking_detail.dart';
import 'package:uichallenge/features/booking_detail/presentation/cubit/booking_detail_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';

class MockGetBookingDetail extends Mock implements GetBookingDetail {}

class MockUpdateBookingDetail extends Mock implements UpdateBookingDetail {}

class MockStorage extends Mock implements Storage {}

void main() {
  late MockGetBookingDetail mockGetBookingDetail;
  late MockUpdateBookingDetail mockUpdateBookingDetail;
  late Storage storage;

  setUpAll(() {
    registerFallbackValue(
      BookingDetail(
        serviceName: 'Service',
        durationMinutes: 60,
        dateTime: DateTime(2025, 1, 1),
        location: 'Location',
        address: 'Address',
      ),
    );
  });

  setUp(() {
    mockGetBookingDetail = MockGetBookingDetail();
    mockUpdateBookingDetail = MockUpdateBookingDetail();
    storage = MockStorage();

    when(() => storage.read(any())).thenReturn(null);
    when(() => storage.write(any(), any<dynamic>())).thenAnswer((_) async {});
    when(() => storage.delete(any())).thenAnswer((_) async {});
    when(storage.clear).thenAnswer((_) async {});
  });

  BookingDetailCubit buildCubit() {
    HydratedBloc.storage = storage;
    return BookingDetailCubit(
      getBookingDetail: mockGetBookingDetail,
      updateBookingDetail: mockUpdateBookingDetail,
    );
  }

  test('initial state is BookingDetailInitial', () {
    final cubit = buildCubit();
    expect(cubit.state, const BookingDetailState.initial());
  });

  group('load()', () {
    final detail = BookingDetail(
      serviceName: 'Total Back & Glutes Renewal',
      durationMinutes: 75,
      dateTime: DateTime(2030, 5, 20, 14, 30),
      location: 'Majestic Vista Hotel',
      address: '123 Main St, Anytown, USA',
    );

    blocTest<BookingDetailCubit, BookingDetailState>(
      'emits [loading, loaded] on success',
      build: () {
        when(() => mockGetBookingDetail()).thenAnswer((_) async => detail);
        return buildCubit();
      },
      act: (cubit) => cubit.load(),
      expect: () => <BookingDetailState>[
        const BookingDetailState.loading(),
        BookingDetailState.loaded(bookingDetail: detail),
      ],
      verify: (_) {
        verify(() => mockGetBookingDetail()).called(1);
      },
    );

    blocTest<BookingDetailCubit, BookingDetailState>(
      'emits [loading, error] on failure',
      build: () {
        when(() => mockGetBookingDetail()).thenThrow(Exception('oops'));
        return buildCubit();
      },
      act: (cubit) => cubit.load(),
      expect: () => const <BookingDetailState>[
        BookingDetailState.loading(),
        BookingDetailState.error(message: 'Failed to load booking detail'),
      ],
      verify: (_) {
        verify(() => mockGetBookingDetail()).called(1);
      },
    );
  });

  group('update()', () {
    final initialDetail = BookingDetail(
      serviceName: 'Initial',
      durationMinutes: 60,
      dateTime: DateTime(2030, 1, 1, 10),
      location: 'Location',
      address: 'Address',
    );
    final updatedDetail = BookingDetail(
      serviceName: 'Updated',
      durationMinutes: 90,
      dateTime: DateTime(2030, 1, 2, 11),
      location: 'New Location',
      address: 'New Address',
    );

    blocTest<BookingDetailCubit, BookingDetailState>(
      'from initial: emits [loading, updated] on success',
      build: () {
        when(() => mockUpdateBookingDetail(any())).thenAnswer((_) async {});
        return buildCubit();
      },
      act: (cubit) => cubit.update(updatedDetail),
      expect: () => <BookingDetailState>[
        const BookingDetailState.loading(),
        BookingDetailState.updated(bookingDetail: updatedDetail),
      ],
      verify: (_) {
        verify(() => mockUpdateBookingDetail(updatedDetail)).called(1);
      },
    );

    blocTest<BookingDetailCubit, BookingDetailState>(
      'from loaded: emits [updated] without loading on success',
      build: () {
        when(() => mockUpdateBookingDetail(any())).thenAnswer((_) async {});
        return buildCubit();
      },
      seed: () => BookingDetailState.loaded(bookingDetail: initialDetail),
      act: (cubit) => cubit.update(updatedDetail),
      expect: () => <BookingDetailState>[
        BookingDetailState.updated(bookingDetail: updatedDetail),
      ],
      verify: (_) {
        verify(() => mockUpdateBookingDetail(updatedDetail)).called(1);
      },
    );

    blocTest<BookingDetailCubit, BookingDetailState>(
      'emits error on failure',
      build: () {
        when(
          () => mockUpdateBookingDetail(any()),
        ).thenThrow(Exception('db error'));
        return buildCubit();
      },
      act: (cubit) => cubit.update(updatedDetail),
      expect: () => const <BookingDetailState>[
        BookingDetailState.loading(),
        BookingDetailState.error(message: 'Failed to save booking detail'),
      ],
      verify: (_) {
        verify(() => mockUpdateBookingDetail(updatedDetail)).called(1);
      },
    );
  });

  group('hydration', () {
    test('toJson returns null for non-persisted states', () {
      final cubit = buildCubit();
      expect(cubit.toJson(const BookingDetailState.initial()), isNull);
      expect(cubit.toJson(const BookingDetailState.loading()), isNull);
    });

    test('toJson/fromJson round-trip for loaded/updated', () {
      final cubit = buildCubit();
      final detail = BookingDetail(
        serviceName: 'Service',
        durationMinutes: 30,
        dateTime: DateTime(2030, 6, 1, 9),
        location: 'Loc',
        address: 'Addr',
      );

      final loaded = BookingDetailState.loaded(bookingDetail: detail);
      final updated = BookingDetailState.updated(bookingDetail: detail);

      final loadedJson = cubit.toJson(loaded);
      final updatedJson = cubit.toJson(updated);

      expect(loadedJson, isNotNull);
      expect(updatedJson, isNotNull);

      final loadedFrom = cubit.fromJson(loadedJson!);
      final updatedFrom = cubit.fromJson(updatedJson!);

      expect(loadedFrom, loaded);
      expect(updatedFrom, updated);
    });

    test('restores state from storage on initialization', () {
      final detail = BookingDetail(
        serviceName: 'Persisted',
        durationMinutes: 45,
        dateTime: DateTime(2031, 1, 1, 8),
        location: 'Persisted Location',
        address: 'Persisted Address',
      );

      final state = BookingDetailState.loaded(bookingDetail: detail);

      // Build a temporary cubit to get the canonical json shape via toJson
      final tempCubit = buildCubit();
      final json = tempCubit.toJson(state)!;

      // Configure storage to return persisted json before constructing the cubit
      when(() => storage.read(any())).thenReturn(json);

      HydratedBloc.storage = storage;
      final hydratedCubit = BookingDetailCubit(
        getBookingDetail: mockGetBookingDetail,
        updateBookingDetail: mockUpdateBookingDetail,
      );

      expect(hydratedCubit.state, state);
    });
  });
}
