import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

import '../../domain/entities/booking_detail.dart';

part 'booking_detail_model.g.dart';

@JsonSerializable(explicitToJson: true)
class BookingDetailModel extends HiveObject {
  final String serviceName;
  final int durationMinutes;
  final DateTime dateTime;
  final String location;
  final String address;

  BookingDetailModel({
    required this.serviceName,
    required this.durationMinutes,
    required this.dateTime,
    required this.location,
    required this.address,
  });

  factory BookingDetailModel.fromJson(Map<String, dynamic> json) =>
      _$BookingDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookingDetailModelToJson(this);

  factory BookingDetailModel.fromEntity(BookingDetail entity) {
    return BookingDetailModel(
      serviceName: entity.serviceName,
      durationMinutes: entity.durationMinutes,
      dateTime: entity.dateTime,
      location: entity.location,
      address: entity.address,
    );
  }

  BookingDetail toEntity() {
    return BookingDetail(
      serviceName: serviceName,
      durationMinutes: durationMinutes,
      dateTime: dateTime,
      location: location,
      address: address,
    );
  }
}
