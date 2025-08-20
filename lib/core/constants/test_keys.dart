// coverage:ignore-file
import 'package:flutter/material.dart';

class TestKeys {
  TestKeys._();

  // Page level keys
  static const Key bookingDetailPage = Key('booking_detail_page');
  static const Key bookingDetailScaffold = Key('booking_detail_scaffold');
  static const Key bookingDetailBody = Key('booking_detail_body');

  // Card keys
  static const Key bookingDetailCard = Key('booking_detail_card');
  static const Key serviceNameText = Key('service_name_text');
  static const Key durationText = Key('duration_text');
  static const Key dateTimeText = Key('date_time_text');
  static const Key locationText = Key('location_text');
  static const Key addressText = Key('address_text');

  // Form keys
  static const Key bookingDetailForm = Key('booking_detail_form');
  static const Key serviceNameField = Key('service_name_field');
  static const Key durationField = Key('duration_field');
  static const Key dateTimeField = Key('date_time_field');
  static const Key locationNameField = Key('location_name_field');
  static const Key addressField = Key('address_field');

  // Button keys
  static const Key datePickerButton = Key('date_picker_button');

  // Loading and error states
  static const Key loadingIndicator = Key('loading_indicator');
  static const Key errorMessage = Key('error_message');

  // Snackbar
  static const Key savedSnackbar = Key('saved_snackbar');
}
