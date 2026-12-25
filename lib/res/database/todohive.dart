import 'package:hive_ce_flutter/adapters.dart';

@GenerateAdapters([AdapterSpec<Todohive>()])
part 'todohive.g.dart';

class Todohive {
  final String headliner;
  final String textins;
  const Todohive({
    required this.headliner,
    required this.textins,
  });
}
