import 'package:uichallenge/features/booking_detail/domain/entities/booking_detail.dart';
import 'package:uichallenge/features/booking_detail/domain/repositories/booking_repository.dart';
import 'package:uichallenge/features/booking_detail/domain/usecases/get_booking_detail.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockBookingRepository extends Mock implements BookingRepository {}

void main() {
  late MockBookingRepository repository;
  late GetBookingDetail usecase;

  setUp(() {
    repository = MockBookingRepository();
    usecase = GetBookingDetail(repository);
  });

  test('returns booking detail from repository', () async {
    final detail = BookingDetail.dummy();
    when(() => repository.getBooking()).thenAnswer((_) async => detail);

    final result = await usecase();

    expect(result, detail);
    verify(() => repository.getBooking()).called(1);
    verifyNoMoreInteractions(repository);
  });

  test('bubbles repository errors', () async {
    when(
      () => repository.getBooking(),
    ).thenAnswer((_) => Future.error(Exception('network')));

    expect(usecase(), throwsA(isA<Exception>()));
    verify(() => repository.getBooking()).called(1);
    verifyNoMoreInteractions(repository);
  });
}
