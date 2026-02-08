import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// A widget that automatically rebuilds when Hive data changes
/// This works perfectly with our RealtimeSyncService!
///
/// When admin changes data in Firestore → RealtimeSyncService updates Hive → This widget rebuilds
class HiveListenerBuilder<T> extends StatelessWidget {
  final String boxName;
  final Widget Function(BuildContext context, Box<T> box) builder;

  const HiveListenerBuilder({
    Key? key,
    required this.boxName,
    required this.builder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box<T>(boxName).listenable(),
      builder: (context, Box<T> box, _) {
        return builder(context, box);
      },
    );
  }
}

/// For untyped boxes (like hadith_surah_data, wudu_data)
class HiveListenerBuilderUntyped extends StatelessWidget {
  final String boxName;
  final Widget Function(BuildContext context, Box box) builder;

  const HiveListenerBuilderUntyped({
    Key? key,
    required this.boxName,
    required this.builder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box(boxName).listenable(),
      builder: (context, Box box, _) {
        return builder(context, box);
      },
    );
  }
}