import 'package:injectable/injectable.dart';

import '../entities/booking_detail.dart';
import '../repositories/booking_repository.dart';

@injectable
class GetBookingDetail {
  final BookingRepository repository;

  const GetBookingDetail(this.repository);

  Future<BookingDetail> call() => repository.getBooking();
}
