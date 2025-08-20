import 'package:uichallenge/hive/hive_registrar.g.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

abstract class HiveInit {
  static Future<void> clear() async {
    await Hive.deleteFromDisk();
    // await Hive.initFlutter("hive");
    final dir = await getApplicationDocumentsDirectory();
    Hive.init(dir.path);
    return;
  }

  static Future<void> init({bool skipInitHive = false}) async {
    if (!skipInitHive) {
      if (kIsWeb) {
        Hive
          ..initFlutter()
          ..registerAdapters();
      } else {
        final dir = await getApplicationDocumentsDirectory();

        // Initialize Hive with the application document directory
        Hive.init(dir.path);

        // Register all adapters
        Hive.registerAdapters();
      }
    }
  }
}
