import 'package:injectable/injectable.dart';

import '../../models/booking_detail_model.dart';
import '../../services/booking_api.dart';

// fake api (can refactor to use with retrofit later)
abstract class IBookingRemoteDataSource {
  // coverage:ignore-start
  factory IBookingRemoteDataSource(FakeBookingApi api) =>
      BookingRemoteDataSource(api);
  // coverage:ignore-end

  Future<BookingDetailModel> getBooking();

  Future<void> updateBooking(BookingDetailModel model);
}

@Injectable(as: IBookingRemoteDataSource)
class BookingRemoteDataSource implements IBookingRemoteDataSource {
  final FakeBookingApi api;

  BookingRemoteDataSource(this.api);

  @override
  Future<BookingDetailModel> getBooking() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return BookingDetailModel(
      serviceName: 'Total Back & Glutes Renewal',
      durationMinutes: 60,
      dateTime: DateTime.now().add(const Duration(days: 1)),
      location: 'Majestic Vista Hotel',
      address: '350 5th Ave, New York, NY 10118',
    );
  }

  @override
  Future<void> updateBooking(BookingDetailModel model) async {
    await Future.delayed(const Duration(milliseconds: 300));
    // Pretend to succeed
  }
}
