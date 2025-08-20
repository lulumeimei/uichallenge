import 'package:uichallenge/core/constants/app_assets.dart';
import 'package:uichallenge/core/constants/app_padding.dart';
import 'package:uichallenge/core/constants/test_keys.dart';
import 'package:uichallenge/features/booking_detail/domain/entities/booking_detail.dart';
import 'package:uichallenge/shared/widgets/ui_card.dart';
import 'package:uichallenge/shared/widgets/ui_tile.dart';
import 'package:uichallenge/shared/widgets/gap.dart';
import 'package:uichallenge/utils/date_time_util.dart';
import 'package:flutter/material.dart';

class BookingDetailCard extends StatelessWidget {
  final BookingDetail bookingDetail;

  const BookingDetailCard({super.key, required this.bookingDetail});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 393,
        child: UICard(
          key: TestKeys.bookingDetailCard,
          padding: AppPadding.card,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UITile(
                key: TestKeys.serviceNameText,
                iconPath: AppAssets.personIcon,
                title: bookingDetail.serviceName,
                subtitle:
                    bookingDetail.durationMinutes.formattedDurationFromMinutes,
              ),
              const Gap.large(),
              UITile(
                key: TestKeys.dateTimeText,
                iconPath: AppAssets.calendarIcon,
                title: bookingDetail.dateTime.formattedDateTime,
                subtitle: bookingDetail.dateTime.formattedDayOfWeek,
              ),
              const Gap.large(),
              UITile(
                key: TestKeys.locationText,
                iconPath: AppAssets.locationIcon,
                title: bookingDetail.location,
                subtitle: bookingDetail.address,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
