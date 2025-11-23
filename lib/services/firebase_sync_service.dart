import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../hive_data/hadith_data.dart';
import '../hive_data/dua_item.dart';
import '../hive_data/dua_category.dart';
import '../hive_data/prayer_step.dart';
import '../hive_data/azkar.dart';
import '../hive_data/wudu_data.dart';
import '../hive_data/allah_name.dart';
import '../hive_data/rabana_dua.dart';
import '../hive_data/rabi_dua.dart';

/// Centralized service for real-time Firebase synchronization
///
/// This service manages all Firestore listeners and automatically updates
/// local Hive cache when admin makes changes in Firebase Console.
///
/// Usage:
/// 1. Initialize in main.dart after Hive initialization
/// 2. Call startListening() to begin real-time sync
/// 3. Use ChangeNotifierProvider to notify UI of changes
class FirebaseSyncService extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Stream subscriptions for cleanup
  final List<StreamSubscription> _subscriptions = [];

  // Connection status
  bool _isConnected = true;
  bool get isConnected => _isConnected;

  // Last sync timestamps
  final Map<String, DateTime> _lastSyncTimes = {};

  // Sync status
  String _syncStatus = 'Initializing...';
  String get syncStatus => _syncStatus;

  /// Start listening to all Firestore collections
  void startListening() {
    _updateStatus('Starting real-time sync...');

    // Listen to all collections
    _listenToHadithData();
    _listenToDuas();
    _listenToPrayerSteps();
    _listenToAzkar();
    _listenToWuduData();
    _listenToAllahNames();
    _listenToQuranicDuas();

    _updateStatus('Real-time sync active');
    debugPrint('🔥 Firebase Sync Service: All listeners started');
  }

  /// Stop all listeners
  void stopListening() {
    for (var subscription in _subscriptions) {
      subscription.cancel();
    }
    _subscriptions.clear();
    _updateStatus('Sync stopped');
    debugPrint('🔥 Firebase Sync Service: All listeners stopped');
  }

  void _updateStatus(String status) {
    _syncStatus = status;
    notifyListeners();
  }

  // ==================== HADITH DATA LISTENER ====================

  void _listenToHadithData() {
    final subscription = _firestore
        .collection('hadees_data')
        .snapshots()
        .listen(
          (snapshot) async {
            try {
              final box = Hive.box('hadith_surah_data');

              for (var change in snapshot.docChanges) {
                final doc = change.doc;
                final surahId = doc.id;

                if (change.type == DocumentChangeType.added ||
                    change.type == DocumentChangeType.modified) {
                  // Update Hive cache
                  final data = doc.data();
                  if (data != null && data['hadiths'] != null) {
                    final hadiths = (data['hadiths'] as List)
                        .map((h) => HadithData(
                              book: h['book'] ?? '',
                              textArabic: h['text_arabic'] ?? '',
                              textUrdu: h['text_urdu'] ?? '',
                              hadithNumber: h['hadith_number']?.toString() ?? '',
                            ))
                        .toList();

                    await box.put(surahId, hadiths);
                    _lastSyncTimes['hadith_$surahId'] = DateTime.now();

                    debugPrint('✅ Hadith updated for Surah $surahId (${hadiths.length} hadiths)');
                  }
                } else if (change.type == DocumentChangeType.removed) {
                  await box.delete(surahId);
                  debugPrint('🗑️ Hadith deleted for Surah $surahId');
                }
              }

              notifyListeners();
            } catch (e) {
              debugPrint('❌ Error syncing hadith data: $e');
            }
          },
          onError: (error) {
            debugPrint('❌ Hadith listener error: $error');
            _isConnected = false;
            notifyListeners();
          },
        );

    _subscriptions.add(subscription);
  }

  // ==================== DUAS LISTENER ====================

  void _listenToDuas() {
    final subscription = _firestore
        .collection('duas')
        .snapshots()
        .listen(
          (snapshot) async {
            try {
              final categoryBox = Hive.box('dua_categories');
              final duaBox = Hive.box('dua_list');

              for (var change in snapshot.docChanges) {
                final doc = change.doc;
                final categoryName = doc.id;

                if (change.type == DocumentChangeType.added ||
                    change.type == DocumentChangeType.modified) {
                  final data = doc.data();
                  if (data != null && data['duas'] != null) {
                    // Store category
                    final category = DuaCategory(
                      category: categoryName,
                    );
                    await categoryBox.put(categoryName, category);

                    // Store duas
                    final duas = (data['duas'] as List)
                        .map((d) => DuaItem.fromMap(d, categoryName))
                        .toList();

                    for (var i = 0; i < duas.length; i++) {
                      await duaBox.put('${categoryName}_$i', duas[i]);
                    }

                    _lastSyncTimes['duas_$categoryName'] = DateTime.now();
                    debugPrint('✅ Duas updated for category $categoryName (${duas.length} duas)');
                  }
                } else if (change.type == DocumentChangeType.removed) {
                  await categoryBox.delete(categoryName);
                  debugPrint('🗑️ Duas category deleted: $categoryName');
                }
              }

              notifyListeners();
            } catch (e) {
              debugPrint('❌ Error syncing duas: $e');
            }
          },
          onError: (error) {
            debugPrint('❌ Duas listener error: $error');
          },
        );

    _subscriptions.add(subscription);
  }

  // ==================== PRAYER STEPS LISTENER ====================

  void _listenToPrayerSteps() {
    final subscription = _firestore
        .collection('prayer_steps')
        .snapshots()
        .listen(
          (snapshot) async {
            try {
              final box = Hive.box('prayer_steps');

              for (var change in snapshot.docChanges) {
                final doc = change.doc;
                final stepId = doc.id;

                if (change.type == DocumentChangeType.added ||
                    change.type == DocumentChangeType.modified) {
                  final data = doc.data();
                  if (data != null) {
                    final step = PrayerStep.fromMap(data, stepId);
                    await box.put(stepId, step);
                    _lastSyncTimes['prayer_step_$stepId'] = DateTime.now();

                    debugPrint('✅ Prayer step updated: $stepId');
                  }
                } else if (change.type == DocumentChangeType.removed) {
                  await box.delete(stepId);
                  debugPrint('🗑️ Prayer step deleted: $stepId');
                }
              }

              notifyListeners();
            } catch (e) {
              debugPrint('❌ Error syncing prayer steps: $e');
            }
          },
          onError: (error) {
            debugPrint('❌ Prayer steps listener error: $error');
          },
        );

    _subscriptions.add(subscription);
  }

  // ==================== AZKAR LISTENER ====================

  void _listenToAzkar() {
    final subscription = _firestore
        .collection('morning_evening_azkar')
        .doc('azkar_list')
        .snapshots()
        .listen(
          (snapshot) async {
            try {
              if (snapshot.exists) {
                final data = snapshot.data();
                if (data != null && data['azkar'] != null) {
                  final box = Hive.box('azkar_data');

                  final azkarList = (data['azkar'] as List)
                      .map((a) => Azkar(
                            arabic: a['arabic'] ?? '',
                            english: a['english'] ?? '',
                            urdu: a['urdu'] ?? '',
                            repeats: a['repeats']?.toString() ?? '',
                          ))
                      .toList();

                  await box.put('azkar_list', azkarList);
                  _lastSyncTimes['azkar'] = DateTime.now();

                  debugPrint('✅ Azkar updated (${azkarList.length} items)');
                  notifyListeners();
                }
              }
            } catch (e) {
              debugPrint('❌ Error syncing azkar: $e');
            }
          },
          onError: (error) {
            debugPrint('❌ Azkar listener error: $error');
          },
        );

    _subscriptions.add(subscription);

    // Also listen to salah_azkar collection
    final salahSubscription = _firestore
        .collection('salah_azkar')
        .snapshots()
        .listen(
          (snapshot) async {
            try {
              final box = Hive.box('azkar_data');

              for (var doc in snapshot.docs) {
                final data = doc.data();
                if (data['azkar'] != null) {
                  final azkarList = (data['azkar'] as List)
                      .map((a) => Azkar(
                            arabic: a['arabic'] ?? '',
                            english: a['english'] ?? '',
                            urdu: a['urdu'] ?? '',
                            repeats: a['repeats']?.toString() ?? '',
                          ))
                      .toList();

                  await box.put('salah_azkar_${doc.id}', azkarList);
                  debugPrint('✅ Salah azkar updated for ${doc.id}');
                }
              }

              notifyListeners();
            } catch (e) {
              debugPrint('❌ Error syncing salah azkar: $e');
            }
          },
        );

    _subscriptions.add(salahSubscription);
  }

  // ==================== WUDU DATA LISTENER ====================

  void _listenToWuduData() {
    final subscription = _firestore
        .collection('wudu')
        .snapshots()
        .listen(
          (snapshot) async {
            try {
              final box = Hive.box('wudu_data');

              for (var doc in snapshot.docs) {
                final data = doc.data();
                if (data != null) {
                  final wuduData = WuduData.fromMap(data);
                  await box.put(doc.id, wuduData);
                  _lastSyncTimes['wudu_${doc.id}'] = DateTime.now();

                  debugPrint('✅ Wudu data updated: ${doc.id}');
                }
              }

              notifyListeners();
            } catch (e) {
              debugPrint('❌ Error syncing wudu data: $e');
            }
          },
          onError: (error) {
            debugPrint('❌ Wudu listener error: $error');
          },
        );

    _subscriptions.add(subscription);
  }

  // ==================== ALLAH NAMES LISTENER ====================

  void _listenToAllahNames() {
    final subscription = _firestore
        .collection('attributes_of_allah')
        .doc('names_list')
        .snapshots()
        .listen(
          (snapshot) async {
            try {
              if (snapshot.exists) {
                final data = snapshot.data();
                if (data != null && data['allah'] != null) {
                  final box = Hive.box('names_of_allah');

                  final names = (data['allah'] as List)
                      .map((n) => AllahName(
                            name: n['name'] ?? '',
                            english: n['english'] ?? '',
                            urdu: n['urdu'] ?? '',
                          ))
                      .toList();

                  await box.put('names_list', names);
                  _lastSyncTimes['allah_names'] = DateTime.now();

                  debugPrint('✅ Allah names updated (${names.length} names)');
                  notifyListeners();
                }
              }
            } catch (e) {
              debugPrint('❌ Error syncing Allah names: $e');
            }
          },
          onError: (error) {
            debugPrint('❌ Allah names listener error: $error');
          },
        );

    _subscriptions.add(subscription);
  }

  // ==================== QURANIC DUAS LISTENER ====================

  void _listenToQuranicDuas() {
    // Listen to Rabana duas
    final rabanaSubscription = _firestore
        .collection('quranic_duas')
        .doc('rabana')
        .snapshots()
        .listen(
          (snapshot) async {
            try {
              if (snapshot.exists) {
                final data = snapshot.data();
                if (data != null && data['prayers'] != null) {
                  final box = Hive.box('rabana_duas');

                  final duas = (data['prayers'] as List)
                      .map((d) => RabanaDua.fromMap(d))
                      .toList();

                  await box.put('rabana_list', duas);
                  _lastSyncTimes['rabana_duas'] = DateTime.now();

                  debugPrint('✅ Rabana duas updated (${duas.length} duas)');
                  notifyListeners();
                }
              }
            } catch (e) {
              debugPrint('❌ Error syncing Rabana duas: $e');
            }
          },
        );

    _subscriptions.add(rabanaSubscription);

    // Listen to Rabi duas
    final rabiSubscription = _firestore
        .collection('quranic_duas')
        .doc('rabi')
        .snapshots()
        .listen(
          (snapshot) async {
            try {
              if (snapshot.exists) {
                final data = snapshot.data();
                if (data != null && data['prayers'] != null) {
                  final box = Hive.box('rabi_duas');

                  final duas = (data['prayers'] as List)
                      .map((d) => RabiDua.fromMap(d))
                      .toList();

                  await box.put('rabi_list', duas);
                  _lastSyncTimes['rabi_duas'] = DateTime.now();

                  debugPrint('✅ Rabi duas updated (${duas.length} duas)');
                  notifyListeners();
                }
              }
            } catch (e) {
              debugPrint('❌ Error syncing Rabi duas: $e');
            }
          },
        );

    _subscriptions.add(rabiSubscription);
  }

  /// Get last sync time for a specific collection
  DateTime? getLastSyncTime(String collectionKey) {
    return _lastSyncTimes[collectionKey];
  }

  /// Force refresh all data
  Future<void> forceRefreshAll() async {
    _updateStatus('Force refreshing all data...');

    // Stop current listeners
    stopListening();

    // Wait a moment
    await Future.delayed(const Duration(milliseconds: 500));

    // Restart listeners
    startListening();

    debugPrint('🔄 Force refresh completed');
  }

  @override
  void dispose() {
    stopListening();
    super.dispose();
  }
}
