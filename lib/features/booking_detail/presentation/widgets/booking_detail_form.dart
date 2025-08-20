// lib/features/booking_detail/presentation/widgets/booking_detail_form.dart

import 'dart:async';

import 'package:uichallenge/core/constants/test_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/booking_detail.dart';

class BookingDetailForm extends StatefulWidget {
  final BookingDetail initialDetail;
  final void Function(BookingDetail) onChanged;

  const BookingDetailForm({
    super.key,
    required this.initialDetail,
    required this.onChanged,
  });

  @override
  State<BookingDetailForm> createState() => _BookingDetailFormState();
}

class _BookingDetailFormState extends State<BookingDetailForm> {
  final _formKey = GlobalKey<FormState>();

  late String _serviceName;
  late int _durationMinutes;
  late DateTime _dateTime;
  late String _location;
  late String _address;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    final d = widget.initialDetail;
    _serviceName = d.serviceName;
    _durationMinutes = d.durationMinutes;
    _dateTime = d.dateTime;
    _location = d.location;
    _address = d.address;
  }

  void _submitIfValid() {
    if (_formKey.currentState?.validate() ?? false) {
      _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 500), () {
        _formKey.currentState?.save();
        widget.onChanged(
          BookingDetail(
            serviceName: _serviceName,
            durationMinutes: _durationMinutes,
            dateTime: _dateTime,
            location: _location,
            address: _address,
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      onChanged: _submitIfValid,
      child: Column(
        key: TestKeys.bookingDetailForm,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextFormField(
            key: TestKeys.serviceNameField,
            initialValue: _serviceName,
            decoration: const InputDecoration(labelText: 'Massage Name'),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Required' : null,
            onSaved: (v) => _serviceName = v!.trim(),
          ),
          const SizedBox(height: 12),
          TextFormField(
            key: TestKeys.durationField,
            initialValue: _durationMinutes.toString(),
            decoration: const InputDecoration(labelText: 'Duration (minutes)'),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Required';
              final parsed = int.tryParse(v);
              if (parsed == null || parsed <= 0) return 'Enter a valid number';
              return null;
            },
            onSaved: (v) => _durationMinutes = int.tryParse(v ?? '') ?? 60,
          ),
          const SizedBox(height: 12),
          GestureDetector(
            key: TestKeys.datePickerButton,
            onTap: () async {
              final date = await showDatePicker(
                context: context,
                initialDate: _dateTime,
                firstDate: DateTime.now().subtract(const Duration(days: 365)),
                lastDate: DateTime.now().add(const Duration(days: 365)),
              );
              if (date != null) {
                final time = await showTimePicker(
                  // ignore: use_build_context_synchronously
                  context: context,
                  initialTime: TimeOfDay.fromDateTime(_dateTime),
                );
                if (time != null) {
                  setState(() {
                    _dateTime = DateTime(
                      date.year,
                      date.month,
                      date.day,
                      time.hour,
                      time.minute,
                    );
                    _submitIfValid();
                  });
                }
              }
            },
            child: InputDecorator(
              key: TestKeys.dateTimeField,
              decoration: const InputDecoration(labelText: 'Date & Time'),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(DateFormat.yMMMMd().add_jm().format(_dateTime)),
                  const Icon(Icons.edit_calendar, size: 18),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            key: TestKeys.locationNameField,
            initialValue: _location,
            decoration: const InputDecoration(labelText: 'Location Name'),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Required' : null,
            onSaved: (v) => _location = v!.trim(),
          ),
          const SizedBox(height: 12),
          TextFormField(
            key: TestKeys.addressField,
            initialValue: _address,
            decoration: const InputDecoration(labelText: 'Location Address'),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Required' : null,
            onSaved: (v) => _address = v!.trim(),
          ),
        ],
      ),
    );
  }
}
