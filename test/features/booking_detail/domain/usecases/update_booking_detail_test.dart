import 'package:uichallenge/features/booking_detail/domain/entities/booking_detail.dart';
import 'package:uichallenge/features/booking_detail/domain/repositories/booking_repository.dart';
import 'package:uichallenge/features/booking_detail/domain/usecases/update_booking_detail.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockBookingRepository extends Mock implements BookingRepository {}

void main() {
  late MockBookingRepository repository;
  late UpdateBookingDetail usecase;

  setUp(() {
    repository = MockBookingRepository();
    usecase = UpdateBookingDetail(repository);
  });

  test('delegates to repository.updateBooking', () async {
    final detail = BookingDetail.dummy();
    when(() => repository.updateBooking(detail)).thenAnswer((_) async {});

    await usecase(detail);

    verify(() => repository.updateBooking(detail)).called(1);
    verifyNoMoreInteractions(repository);
  });

  test('bubbles repository errors', () async {
    final detail = BookingDetail.dummy();
    when(
      () => repository.updateBooking(detail),
    ).thenAnswer((_) => Future.error(Exception('db')));

    expect(() => usecase(detail), throwsA(isA<Exception>()));
    verify(() => repository.updateBooking(detail)).called(1);
    verifyNoMoreInteractions(repository);
  });
}
