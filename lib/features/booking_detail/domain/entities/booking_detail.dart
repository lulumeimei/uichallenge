import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_detail.freezed.dart';
part 'booking_detail.g.dart';

@freezed
sealed class BookingDetail with _$BookingDetail {
  const factory BookingDetail({
    required String serviceName,
    required int durationMinutes,
    required DateTime dateTime,
    required String location,
    required String address,
  }) = _BookingDetail;

  factory BookingDetail.fromJson(Map<String, dynamic> json) =>
      _$BookingDetailFromJson(json);

  factory BookingDetail.dummy() => BookingDetail(
    serviceName: 'Total Back & Glutes Renewal',
    durationMinutes: 60,
    dateTime: DateTime.now().add(const Duration(days: 1)),
    location: 'Majestic Vista Hotel',
    address: '123 Main St, Anytown, USA',
  );
}
