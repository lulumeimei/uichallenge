// lib/features/booking_detail/data/repositories/booking_repository_impl.dart

import 'package:injectable/injectable.dart';

import '../../domain/entities/booking_detail.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/local/booking_local_data_source.dart';
import '../datasources/remote/booking_remote_data_source.dart';
import '../models/booking_detail_model.dart';

@Injectable(as: BookingRepository)
class BookingRepositoryImpl implements BookingRepository {
  final IBookingRemoteDataSource remote;
  final IBookingLocalDataSource local;

  BookingRepositoryImpl({required this.remote, required this.local});

  @override
  Future<BookingDetail> getBooking() async {
    try {
      // get from cache if exists since the api is dummy (to avoid api data overwriting local data)
      final cached = await local.getBooking();
      if (cached != null) return cached.toEntity();
      final response = await remote.getBooking(); // JSON from fake or real API
      await local.cacheBooking(response); // store latest to Hive
      return response.toEntity();
    } catch (_) {
      // fallback to local if remote fails
      final cached = await local.getBooking();
      if (cached != null) return cached.toEntity();
      rethrow;
    }
  }

  @override
  Future<void> updateBooking(BookingDetail detail) async {
    final model = BookingDetailModel.fromEntity(detail);
    await remote.updateBooking(model);
    await local.cacheBooking(model);
  }
}
