import 'package:uichallenge/features/booking_detail/data/datasources/local/booking_local_data_source.dart';
import 'package:uichallenge/features/booking_detail/data/models/booking_detail_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:hive_ce/hive.dart';

class MockBox extends Mock implements Box<BookingDetailModel> {}

void main() {
  late MockBox box;
  late BookingLocalDataSource ds;

  setUp(() {
    box = MockBox();
    ds = BookingLocalDataSource(box);
  });

  test('getBooking reads key "booking"', () async {
    final model = BookingDetailModel(
      serviceName: 'S',
      durationMinutes: 10,
      dateTime: DateTime(2030, 1, 1),
      location: 'L',
      address: 'A',
    );
    when(() => box.get('booking')).thenReturn(model);

    final result = await ds.getBooking();
    expect(result, model);
    verify(() => box.get('booking')).called(1);
  });

  test('cacheBooking writes key "booking"', () async {
    final model = BookingDetailModel(
      serviceName: 'S',
      durationMinutes: 10,
      dateTime: DateTime(2030, 1, 1),
      location: 'L',
      address: 'A',
    );
    when(() => box.put('booking', model)).thenAnswer((_) async {});

    await ds.cacheBooking(model);
    verify(() => box.put('booking', model)).called(1);
  });
}


