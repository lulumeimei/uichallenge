import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/booking_detail.dart';

part 'booking_detail_state.freezed.dart';
part 'booking_detail_state.g.dart';

@freezed
sealed class BookingDetailState with _$BookingDetailState {
  const factory BookingDetailState.initial() = BookingDetailInitial;

  const factory BookingDetailState.loading() = BookingDetailLoading;

  const factory BookingDetailState.loaded({
    required BookingDetail bookingDetail,
  }) = BookingDetailLoaded;

  const factory BookingDetailState.updated({
    required BookingDetail bookingDetail,
  }) = BookingDetailUpdated;

  const factory BookingDetailState.error({required String message}) =
      BookingDetailError;

  factory BookingDetailState.fromJson(Map<String, dynamic> json) =>
      _$BookingDetailStateFromJson(json);
}
