import 'package:integration_test/integration_test.dart';

import 'booking_detail_test.dart' as booking_detail;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // Run all integration tests
  booking_detail.main();
}
