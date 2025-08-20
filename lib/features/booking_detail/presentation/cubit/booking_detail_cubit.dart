import 'package:uichallenge/features/booking_detail/domain/entities/booking_detail.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/get_booking_detail.dart';
import '../../domain/usecases/update_booking_detail.dart';
import 'booking_detail_state.dart';

export 'booking_detail_state.dart';

@singleton
class BookingDetailCubit extends HydratedCubit<BookingDetailState> {
  final GetBookingDetail getBookingDetail;
  final UpdateBookingDetail updateBookingDetail;

  BookingDetailCubit({
    required this.getBookingDetail,
    required this.updateBookingDetail,
  }) : super(const BookingDetailState.initial());

  Future<void> load() async {
    emit(const BookingDetailState.loading());
    try {
      final detail = await getBookingDetail();
      emit(BookingDetailState.loaded(bookingDetail: detail));
    } catch (e) {
      emit(
        const BookingDetailState.error(
          message: 'Failed to load booking detail',
        ),
      );
    }
  }

  Future<void> update(BookingDetail updated) async {
    if (state is! BookingDetailLoaded && state is! BookingDetailUpdated) {
      emit(const BookingDetailState.loading());
    }
    try {
      await updateBookingDetail(updated);
      emit(BookingDetailState.updated(bookingDetail: updated));
    } catch (e) {
      emit(
        const BookingDetailState.error(
          message: 'Failed to save booking detail',
        ),
      );
    }
  }

  @override
  BookingDetailState? fromJson(Map<String, dynamic> json) {
    try {
      return BookingDetailState.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(BookingDetailState state) {
    return state.maybeWhen(
      loaded: (bookingDetail) => {
        'runtimeType': 'loaded',
        'bookingDetail': bookingDetail.toJson(),
      },
      updated: (bookingDetail) => {
        'runtimeType': 'updated',
        'bookingDetail': bookingDetail.toJson(),
      },
      orElse: () => null,
    );
  }
}
