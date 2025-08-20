import 'package:uichallenge/features/booking_detail/data/models/booking_detail_model.dart';
import 'package:hive_ce/hive.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([AdapterSpec<BookingDetailModel>()])
// This is for code generation
// ignore: unused_element
void _() {}
