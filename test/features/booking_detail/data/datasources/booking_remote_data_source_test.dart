import 'package:uichallenge/features/booking_detail/data/datasources/remote/booking_remote_data_source.dart';
import 'package:uichallenge/features/booking_detail/data/models/booking_detail_model.dart';
import 'package:uichallenge/features/booking_detail/data/services/booking_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockApi extends Mock implements FakeBookingApi {}

void main() {
  late MockApi api;
  late IBookingRemoteDataSource ds;

  setUp(() {
    api = MockApi();
    ds = BookingRemoteDataSource(api);
  });

  test('getBooking returns a model (smoke)', () async {
    // Current implementation ignores API, but keep a smoke test in case it changes later
    final result = await ds.getBooking();
    expect(result, isA<BookingDetailModel>());
  });

  test('updateBooking completes', () async {
    final model = BookingDetailModel(
      serviceName: 'S',
      durationMinutes: 10,
      dateTime: DateTime(2030, 1, 1),
      location: 'L',
      address: 'A',
    );
    await ds.updateBooking(model);
  });
}


