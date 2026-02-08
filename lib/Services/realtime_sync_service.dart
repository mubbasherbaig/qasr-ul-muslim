import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import '../hive_data/allah_name.dart';
import '../hive_data/azkar.dart';
import '../hive_data/dua_category.dart';
import '../hive_data/dua_item.dart';
import '../hive_data/prayer_step.dart';
import '../hive_data/quranic_word.dart';
import '../hive_data/rabana_dua.dart';
import '../hive_data/rabi_dua.dart';
import '../hive_data/hadith_data.dart';
import '../hive_data/wudu_data.dart';

/// Centralized Real-time Sync Service
/// This service manages Firestore listeners for all collections
/// and automatically updates Hive cache when data changes
class RealtimeSyncService {
  static bool _isInitialized = false;

  /// Initialize all Firestore listeners
  /// Call this once at app startup
  static Future<void> initializeAllListeners() async {
    if (_isInitialized) {
      print("✅ Realtime sync already initialized");
      return;
    }

    print("🔄 Initializing realtime sync for all collections...");

    // Initialize all listeners
    await Future.wait([
      _listenToAllahNames(),
      _listenToAzkar(),
      _listenToDuas(),
      _listenToRabanaDuas(),
      _listenToRabiDuas(),
      _listenToPrayerSteps(),
      _listenToHadith(),
      _listenToWudu(),
      _listenToSalahAzkar(),
      _listenToQuranicWords(),
    ]);

    _isInitialized = true;
    print("✅ All realtime listeners initialized successfully!");
  }

  /// ==================== ALLAH NAMES LISTENER ====================
  static Future<void> _listenToAllahNames() async {
    try {
      FirebaseFirestore.instance
          .collection('attributes_of_allah')
          .doc('names_list')
          .snapshots()
          .listen((snapshot) async {
        if (!snapshot.exists || snapshot.data() == null) return;

        final data = snapshot.data() as Map<String, dynamic>;
        if (!data.containsKey('allah')) return;

        List<dynamic> fetchedNames = data['allah'];
        List<AllahName> allahNames = fetchedNames
            .map((e) => AllahName.fromMap(e as Map<String, dynamic>))
            .toList();

        // Update Hive cache
        final box = Hive.box<AllahName>('names_of_allah');
        await box.clear();
        await box.addAll(allahNames);

        print("🔄 Allah Names updated: ${allahNames.length} items");
      });
    } catch (e) {
      print("❌ Error listening to Allah Names: $e");
    }
  }

  /// ==================== AZKAR LISTENER ====================
  static Future<void> _listenToAzkar() async {
    try {
      FirebaseFirestore.instance
          .collection('morning_evening_azkar')
          .doc('azkar_list')
          .snapshots()
          .listen((snapshot) async {
        if (!snapshot.exists || snapshot.data() == null) return;

        final data = snapshot.data() as Map<String, dynamic>;
        if (!data.containsKey('azkar')) return;

        // ✅ FIX: Handle both Map and List
        List<Map<String, dynamic>> rawAzkarList = [];
        final azkarData = data['azkar'];

        if (azkarData is List) {
          rawAzkarList = List<Map<String, dynamic>>.from(
              azkarData.map((e) => Map<String, dynamic>.from(e as Map))
          );
        } else if (azkarData is Map) {
          rawAzkarList = (azkarData as Map<String, dynamic>).values
              .map((e) => Map<String, dynamic>.from(e as Map))
              .toList();
        }

        List<Azkar> azkarList = rawAzkarList.map((item) {
          return Azkar.fromMap(item);
        }).toList();

        // Update Hive cache
        final box = Hive.box<Azkar>('azkar_data');
        await box.clear();
        await box.addAll(azkarList);

        print("🔄 Azkar updated: ${azkarList.length} items");
      });
    } catch (e) {
      print("❌ Error listening to Azkar: $e");
    }
  }

  /// ==================== DUAS LISTENER ====================
  static Future<void> _listenToDuas() async {
    try {
      FirebaseFirestore.instance
          .collection('duas')
          .snapshots()
          .listen((snapshot) async {
        List<DuaCategory> duaCategories = [];
        List<DuaItem> duaList = [];

        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data();
          if (!data.containsKey("duas")) continue;

          // Create a DuaCategory
          DuaCategory category = DuaCategory(category: doc.id);
          duaCategories.add(category);

          // ✅ FIX: Handle both Map and List
          List<dynamic> duasRaw = [];
          final duasData = data["duas"];

          if (duasData is List) {
            duasRaw = duasData;
          } else if (duasData is Map) {
            duasRaw = (duasData as Map<String, dynamic>).values.toList();
          }

          // Extract duas
          for (var duaItem in duasRaw) {
            DuaItem dua = DuaItem.fromMap(duaItem, doc.id);
            duaList.add(dua);
          }
        }

        // Update Hive cache
        final categoryBox = Hive.box<DuaCategory>('dua_categories');
        final duaBox = Hive.box<DuaItem>('dua_list');

        await categoryBox.clear();
        await duaBox.clear();
        await categoryBox.addAll(duaCategories);
        await duaBox.addAll(duaList);

        print("🔄 Duas updated: ${duaList.length} items in ${duaCategories.length} categories");
      });
    } catch (e) {
      print("❌ Error listening to Duas: $e");
    }
  }

  /// ==================== RABANA DUAS LISTENER ====================
  static Future<void> _listenToRabanaDuas() async {
    try {
      FirebaseFirestore.instance
          .collection('quranic_duas')
          .doc('rabana')
          .snapshots()
          .listen((snapshot) async {
        if (!snapshot.exists || snapshot.data() == null) return;

        final data = snapshot.data() as Map<String, dynamic>;
        if (!data.containsKey('prayers')) return;

        // ✅ FIX: Handle both Map and List
        List<Map<String, dynamic>> fetchedDuas = [];
        final prayersData = data['prayers'];

        if (prayersData is List) {
          fetchedDuas = List<Map<String, dynamic>>.from(
              prayersData.map((e) => Map<String, dynamic>.from(e as Map))
          );
        } else if (prayersData is Map) {
          final mapData = prayersData as Map<String, dynamic>;
          fetchedDuas = mapData.values
              .map((e) => Map<String, dynamic>.from(e as Map))
              .toList();
        }

        List<RabanaDua> rabanaDuas = fetchedDuas
            .map((e) => RabanaDua.fromMap(e))
            .toList()
          ..sort((a, b) => a.id.compareTo(b.id));

        // Update Hive cache
        final box = Hive.box<RabanaDua>('rabana_duas');
        await box.clear();
        await box.addAll(rabanaDuas);

        print("🔄 Rabana Duas updated: ${rabanaDuas.length} items");
      });
    } catch (e) {
      print("❌ Error listening to Rabana Duas: $e");
    }
  }

  /// ==================== RABI DUAS LISTENER ====================
  static Future<void> _listenToRabiDuas() async {
    try {
      FirebaseFirestore.instance
          .collection('quranic_duas')
          .doc('rabi')
          .snapshots()
          .listen((snapshot) async {
        if (!snapshot.exists || snapshot.data() == null) return;

        final data = snapshot.data() as Map<String, dynamic>;
        if (!data.containsKey('prayers')) return;

        // ✅ FIX: Handle both Map and List
        List<Map<String, dynamic>> rawList = [];
        final prayersData = data['prayers'];

        if (prayersData is List) {
          rawList = List<Map<String, dynamic>>.from(
              prayersData.map((e) => Map<String, dynamic>.from(e as Map))
          );
        } else if (prayersData is Map) {
          final mapData = prayersData as Map<String, dynamic>;
          rawList = mapData.values
              .map((e) => Map<String, dynamic>.from(e as Map))
              .toList();
        }

        final fetched = rawList.asMap().entries.map((entry) {
          final idx = entry.key;
          final map = entry.value;
          final int id = map['id'] is int ? map['id'] as int : (idx + 1);
          return RabiDua(
            id: id,
            surahNumber: map['surah_number'] as String? ?? '',
            arabic: map['arabic'] as String? ?? '',
            urduTranslation: map['urdu_translation'] as String? ?? '',
          );
        }).toList()
          ..sort((a, b) => a.id.compareTo(b.id));

        // Update Hive cache
        final box = Hive.box<RabiDua>('rabi_duas');
        await box.clear();
        await box.addAll(fetched);

        print("🔄 Rabi Duas updated: ${fetched.length} items");
      });
    } catch (e) {
      print("❌ Error listening to Rabi Duas: $e");
    }
  }

  /// ==================== PRAYER STEPS LISTENER ====================
  static Future<void> _listenToPrayerSteps() async {
    try {
      FirebaseFirestore.instance
          .collection('prayer_steps')
          .orderBy('step_id')
          .snapshots()
          .listen((snapshot) async {
        List<PrayerStep> updatedSteps = snapshot.docs.map((doc) {
          return PrayerStep.fromMap(doc.data(), doc.id);
        }).toList();

        // Update Hive cache
        final box = Hive.box<PrayerStep>('prayer_steps');
        await box.clear();
        await box.addAll(updatedSteps);

        print("🔄 Prayer Steps updated: ${updatedSteps.length} items");
      });
    } catch (e) {
      print("❌ Error listening to Prayer Steps: $e");
    }
  }

  /// ==================== HADITH LISTENER ====================
  static Future<void> _listenToHadith() async {
    try {
      FirebaseFirestore.instance
          .collection('hadees_data')
          .snapshots()
          .listen((snapshot) async {
        for (var doc in snapshot.docs) {
          final data = doc.data();
          if (!data.containsKey('hadiths')) continue;

          // ✅ FIX: Handle both Map and List
          List<dynamic> rawHadithList = [];
          final hadithsData = data['hadiths'];

          if (hadithsData is List) {
            rawHadithList = hadithsData;
          } else if (hadithsData is Map) {
            rawHadithList = (hadithsData as Map<String, dynamic>).values.toList();
          }

          // Convert to Hadith objects
          List<Hadith> hadithObjects = rawHadithList.map((item) {
            return Hadith.fromMap(item as Map<String, dynamic>);
          }).toList();

          // Update Hive cache for this surah
          final box = Hive.box('hadith_surah_data');
          await box.put(doc.id, hadithObjects);

          print("🔄 Hadith updated: Surah ${doc.id} - ${hadithObjects.length} hadiths");
        }
      });
    } catch (e) {
      print("❌ Error listening to Hadith: $e");
    }
  }

  /// ==================== WUDU LISTENER ====================
  static Future<void> _listenToWudu() async {
    try {
      FirebaseFirestore.instance
          .collection('wudu')
          .doc('1')
          .snapshots()
          .listen((snapshot) async {
        if (!snapshot.exists || snapshot.data() == null) return;

        final data = snapshot.data() as Map<String, dynamic>;
        WuduData wuduData = WuduData.fromMap(data);

        // Update Hive cache
        final box = Hive.box('wudu_data');
        await box.put('1', wuduData);

        print("🔄 Wudu data updated");
      });
    } catch (e) {
      print("❌ Error listening to Wudu: $e");
    }
  }

  /// ==================== SALAH AZKAR LISTENER ====================
  static Future<void> _listenToSalahAzkar() async {
    final docIds = ['adhan', 'salah', 'after_salah'];

    for (String docId in docIds) {
      FirebaseFirestore.instance
          .collection('salah_azkar')
          .doc(docId)
          .snapshots()
          .listen((snapshot) async {
        if (!snapshot.exists || snapshot.data() == null) return;

        var data = snapshot.data() as Map<String, dynamic>;

        // ✅ FIX: Convert Map to List for nested data
        data = _convertMapsToLists(data);

        final box = Hive.box('salah_azkar');
        await box.put(docId, data);
        print("🔄 Salah Azkar ($docId) updated");
      });
    }
  }

// ✅ Helper function to convert Maps with numeric keys to Lists
  static Map<String, dynamic> _convertMapsToLists(Map<String, dynamic> data) {
    final result = <String, dynamic>{};

    data.forEach((key, value) {
      if (value is Map) {
        // Check if all keys are numeric
        final keys = (value as Map).keys.toList();
        final allNumeric = keys.every((k) => int.tryParse(k.toString()) != null);

        if (allNumeric) {
          // Convert to List
          final sorted = keys.map((k) => int.parse(k.toString())).toList()..sort();
          final list = sorted.map((i) => _convertMapsToLists(
              Map<String, dynamic>.from(value[i.toString()] as Map)
          )).toList();
          result[key] = list;
        } else {
          // Keep as Map but recurse
          result[key] = _convertMapsToLists(Map<String, dynamic>.from(value as Map));
        }
      } else {
        result[key] = value;
      }
    });

    return result;
  }

  /// ==================== QURANIC WORDS LISTENER ====================
  static Future<void> _listenToQuranicWords() async {
    try {
      final levels = ['level_1', 'level_2', 'level_3'];

      for (String level in levels) {
        FirebaseFirestore.instance
            .collection('quranic_words')
            .doc(level)
            .snapshots()
            .listen((snapshot) async {
          if (!snapshot.exists || snapshot.data() == null) return;

          final data = snapshot.data() as Map<String, dynamic>;
          final box = Hive.box('quranic_words_data');

          // Process each category in the level
          Map<String, List<QuranicWord>> levelData = {};

          for (var entry in data.entries) {
            final categoryName = entry.key;
            final categoryData = entry.value;

            List<QuranicWord> words = [];

            // ✅ Handle BOTH List AND Map formats
            if (categoryData is List) {
              // Format: [{}, {}, {}]
              for (var item in categoryData) {
                if (item is Map) {
                  if (item.containsKey('items') && item['items'] is List) {
                    // Level 3 active_passive nested structure
                    final listName = item['list_name'] ?? '';
                    final urduHeading = item['urduheading'] ?? '';
                    final engHeading = item['engheading'] ?? '';
                    final items = item['items'] as List;

                    for (var subItem in items) {
                      var wordMap = Map<String, dynamic>.from(subItem as Map);
                      wordMap['list_name'] = listName;
                      wordMap['urduheading'] = urduHeading;
                      wordMap['engheading'] = engHeading;
                      words.add(QuranicWord.fromMap(wordMap));
                    }
                  } else {
                    words.add(QuranicWord.fromMap(Map<String, dynamic>.from(item as Map)));
                  }
                }
              }
            } else if (categoryData is Map) {
              // ✅ Format: {0: {}, 1: {}, 2: {}}
              final mapData = categoryData as Map<String, dynamic>;

              // Sort by numeric keys
              final sortedKeys = mapData.keys.toList()..sort((a, b) {
                final aNum = int.tryParse(a.toString()) ?? 0;
                final bNum = int.tryParse(b.toString()) ?? 0;
                return aNum.compareTo(bNum);
              });

              for (var key in sortedKeys) {
                final item = mapData[key];
                if (item is Map) {
                  if (item.containsKey('items') && item['items'] is List) {
                    // Level 3 active_passive nested structure
                    final listName = item['list_name'] ?? '';
                    final urduHeading = item['urduheading'] ?? '';
                    final engHeading = item['engheading'] ?? '';
                    final items = item['items'] as List;

                    for (var subItem in items) {
                      var wordMap = Map<String, dynamic>.from(subItem as Map);
                      wordMap['list_name'] = listName;
                      wordMap['urduheading'] = urduHeading;
                      wordMap['engheading'] = engHeading;
                      words.add(QuranicWord.fromMap(wordMap));
                    }
                  } else {
                    words.add(QuranicWord.fromMap(Map<String, dynamic>.from(item as Map)));
                  }
                }
              }
            }

            levelData[categoryName] = words;
          }

          // Save to Hive
          await box.put(level, levelData);

          final totalWords = levelData.values.fold(0, (sum, list) => sum + list.length);
          print("🔄 Quranic Words updated: $level - ${levelData.length} categories, $totalWords words");

          // Debug: Print each category
          levelData.forEach((key, value) {
            print("   📁 $key: ${value.length} words");
          });
        });
      }
    } catch (e) {
      print("❌ Error listening to Quranic Words: $e");
    }
  }

  /// Stop all listeners (if needed for cleanup)
  static void dispose() {
    _isInitialized = false;
    print("🔄 Realtime sync disposed");
  }
}