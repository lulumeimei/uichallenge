import 'package:injectable/injectable.dart';

import '../entities/booking_detail.dart';
import '../repositories/booking_repository.dart';

@injectable
class UpdateBookingDetail {
  final BookingRepository repository;

  const UpdateBookingDetail(this.repository);

  Future<void> call(BookingDetail detail) => repository.updateBooking(detail);
}
