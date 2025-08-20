// lib/features/booking_detail/data/datasources/booking_local_data_source.dart

import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';

import '../../models/booking_detail_model.dart';

abstract class IBookingLocalDataSource {
  static const bookingBoxName = 'booking';
  Future<BookingDetailModel?> getBooking();

  Future<void> cacheBooking(BookingDetailModel model);
}

@Injectable(as: IBookingLocalDataSource)
class BookingLocalDataSource implements IBookingLocalDataSource {
  final Box<BookingDetailModel> box;

  BookingLocalDataSource(this.box);

  @override
  Future<BookingDetailModel?> getBooking() async {
    return box.get('booking');
  }

  @override
  Future<void> cacheBooking(BookingDetailModel model) async {
    await box.put('booking', model);
  }
}
