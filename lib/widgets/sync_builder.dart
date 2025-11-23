import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firebase_sync_service.dart';

/// A widget that rebuilds when Firebase data changes
///
/// Use this widget to wrap any screen or widget that displays
/// data from Firebase. It will automatically rebuild when the
/// admin makes changes in the Firebase Console.
///
/// Example usage:
/// ```dart
/// SyncBuilder(
///   builder: (context) {
///     // Fetch data from Hive here
///     final azkar = Hive.box('azkar_data').get('azkar_list');
///     return ListView(children: ...);
///   },
/// )
/// ```
class SyncBuilder extends StatelessWidget {
  final Widget Function(BuildContext context) builder;
  final Widget Function(BuildContext context)? loadingBuilder;

  const SyncBuilder({
    Key? key,
    required this.builder,
    this.loadingBuilder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<FirebaseSyncService>(
      builder: (context, syncService, _) {
        return builder(context);
      },
    );
  }
}

/// A connection status indicator widget
///
/// Shows a small indicator at the top of the screen when
/// the app is syncing data or loses connection.
class SyncStatusIndicator extends StatelessWidget {
  const SyncStatusIndicator({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<FirebaseSyncService>(
      builder: (context, syncService, _) {
        if (!syncService.isConnected) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            color: Colors.red.shade700,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.cloud_off, color: Colors.white, size: 16),
                SizedBox(width: 8),
                Text(
                  'No connection - Changes will sync when online',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          );
        }

        // Show sync status
        if (syncService.syncStatus == 'Starting real-time sync...' ||
            syncService.syncStatus == 'Force refreshing all data...') {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            color: Colors.blue.shade700,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  'Syncing...',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          );
        }

        // Don't show anything when sync is active and connected
        return const SizedBox.shrink();
      },
    );
  }
}

/// Extension to easily access the sync service
extension SyncServiceExtension on BuildContext {
  FirebaseSyncService get syncService => Provider.of<FirebaseSyncService>(this, listen: false);

  /// Force refresh all data from Firebase
  Future<void> forceRefresh() => syncService.forceRefreshAll();

  /// Get last sync time for a collection
  DateTime? getLastSyncTime(String collectionKey) => syncService.getLastSyncTime(collectionKey);
}
