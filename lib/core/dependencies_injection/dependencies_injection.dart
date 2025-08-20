// coverage:ignore-file
import 'package:uichallenge/core/dependencies_injection/dependencies_injection.config.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_ce/hive.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/booking_detail/data/models/booking_detail_model.dart';
import '../../hive/hive_init.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> configureDependencies() async {
  await HiveInit.init();
  final bookingBox = await Hive.openBox<BookingDetailModel>('booking');
  getIt.registerSingleton<Box<BookingDetailModel>>(bookingBox);
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );
  getIt.init();
}
