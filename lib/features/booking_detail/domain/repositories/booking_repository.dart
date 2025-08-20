import '../entities/booking_detail.dart';

abstract class BookingRepository {
  Future<BookingDetail> getBooking();
  Future<void> updateBooking(BookingDetail detail);
}
