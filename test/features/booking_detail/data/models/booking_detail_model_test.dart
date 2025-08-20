import 'package:uichallenge/features/booking_detail/data/models/booking_detail_model.dart';
import 'package:uichallenge/features/booking_detail/domain/entities/booking_detail.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BookingDetailModel', () {
    final fixedDate = DateTime(2030, 5, 20, 14, 30, 15, 123);
    final entity = BookingDetail(
      serviceName: 'Service',
      durationMinutes: 75,
      dateTime: fixedDate,
      location: 'Location',
      address: 'Address',
    );

    test('fromEntity copies all fields', () {
      final model = BookingDetailModel.fromEntity(entity);

      expect(model.serviceName, entity.serviceName);
      expect(model.durationMinutes, entity.durationMinutes);
      expect(model.dateTime, entity.dateTime);
      expect(model.location, entity.location);
      expect(model.address, entity.address);
    });

    test('toEntity returns value-equal BookingDetail', () {
      final model = BookingDetailModel.fromEntity(entity);
      final backToEntity = model.toEntity();

      expect(backToEntity, entity);
    });

    test('toJson/fromJson round trip preserves values', () {
      final model = BookingDetailModel.fromEntity(entity);
      final json = model.toJson();

      // Ensure expected keys exist
      expect(
        json.keys.toSet(),
        containsAll(<String>{
          'serviceName',
          'durationMinutes',
          'dateTime',
          'location',
          'address',
        }),
      );

      // dateTime should be serialized as ISO-8601 string that parses back the same instant
      final iso = json['dateTime'] as String;
      expect(DateTime.parse(iso), fixedDate);

      final decoded = BookingDetailModel.fromJson(json);
      expect(decoded.serviceName, 'Service');
      expect(decoded.durationMinutes, 75);
      expect(decoded.dateTime, fixedDate);
      expect(decoded.location, 'Location');
      expect(decoded.address, 'Address');

      // And converting back to entity remains equal
      expect(decoded.toEntity(), entity);
    });
  });
}
