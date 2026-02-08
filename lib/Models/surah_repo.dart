// lib/Models/surah_repo.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

// Import constants so we can write into the global lists
import '../constants.dart';

class SurahRepository {
  static final CollectionReference _collectionRef =
  FirebaseFirestore.instance.collection('quranic_surahs');

  static bool _hasListener = false;

  // ── Hive setup ───────────────────────────────────────────────
  static Future<void> initializeHive() async {
    if (!Hive.isBoxOpen('surah_data')) {
      await Hive.openBox('surah_data');
      print("✅ Hive box 'surah_data' opened.");
    }
  }

  // ── Main entry-point: call once during app startup ──────────
  /// Loads all 37 surahs (78-114) into the global variables.
  /// Order: Hive cache  →  Firestore  →  starts real-time listener.
  static Future<void> fetchAllSurahs() async {
    await initializeHive();
    final box = Hive.box('surah_data');

    for (int num = 78; num <= 114; num++) {
      final key = num.toString();
      List<dynamic> ayatData = [];

      // 1) Try Hive first (fast, offline)
      if (box.containsKey(key)) {
        final rawData = box.get(key);
        if (rawData is List) {
          ayatData = rawData;
          print("✅ Surah $num loaded from Hive (${ayatData.length} entries)");
        } else {
          // corrupted entry — drop it
          await box.delete(key);
        }
      }

      // 2) Hive miss → fetch from Firestore
      if (ayatData.isEmpty) {
        try {
          final doc = await _collectionRef.doc(key).get();
          if (doc.exists && doc.data() != null) {
            final data = doc.data() as Map<String, dynamic>;
            ayatData = data['ayat'] as List<dynamic>;
            // cache for next time
            await box.put(key, ayatData);
            print("✅ Surah $num fetched from Firestore (${ayatData.length} entries)");
          } else {
            print("⚠️ Surah $num not found in Firestore");
          }
        } catch (e) {
          print("❌ Error fetching Surah $num from Firestore: $e");
        }
      }

      // 3) Write into globals + surahfiles[]
      if (ayatData.isNotEmpty) {
        _assignToGlobal(num, ayatData);
      }
    }

    // 4) Background listener for admin-panel changes
    _listenForUpdates();
  }

  // ── Real-time listener ───────────────────────────────────────
  /// Whenever the admin panel edits a surah, Firestore pushes the
  /// update here and we refresh both Hive and the running globals.
  static void _listenForUpdates() {
    if (_hasListener) return;
    _hasListener = true;

    _collectionRef.snapshots().listen((snapshot) async {
      final box = Hive.box('surah_data');

      for (var doc in snapshot.docs) {
        final surahNum = int.tryParse(doc.id);
        if (surahNum == null) continue;

        final data = doc.data() as Map<String, dynamic>;
        if (!data.containsKey('ayat')) continue;

        final ayatData = data['ayat'] as List<dynamic>;

        // update cache
        await box.put(doc.id, ayatData);

        // update running globals so the UI picks it up immediately
        _assignToGlobal(surahNum, ayatData);

        print("🔄 Surah $surahNum updated via real-time listener");
      }
    }, onError: (e) {
      print("❌ Surah listener error: $e");
    });
  }

  // ── Global-variable writer ───────────────────────────────────
  /// Writes `data` into BOTH the named global (naba, bayinah, …)
  /// AND surahfiles[index] so the surah-list screen sees it too.
  static void _assignToGlobal(int surahNum, List<dynamic> data) {
    // Always update surahfiles in-place (safe even if it was
    // already lazily initialised with the old empty lists)
    final idx = surahNum - 78;               // 78→0, 79→1, … 114→36
    if (idx >= 0 && idx < surahfiles.length) {
      surahfiles[idx] = data;
    }

    // Also update the named globals (in case anything else
    // references them directly)
    switch (surahNum) {
      case 78:  naba        = data; break;
      case 79:  naziat      = data; break;
      case 80:  abasa       = data; break;
      case 81:  takwir      = data; break;
      case 82:  infitar     = data; break;
      case 83:  mutaffifin  = data; break;
      case 84:  inshiqaq    = data; break;
      case 85:  buruj       = data; break;
      case 86:  tariq       = data; break;
      case 87:  aala        = data; break;
      case 88:  ghashiyah   = data; break;
      case 89:  fajar       = data; break;
      case 90:  balad       = data; break;
      case 91:  shams       = data; break;
      case 92:  layl        = data; break;
      case 93:  dhuha       = data; break;
      case 94:  inshirah    = data; break;
      case 95:  tin         = data; break;
      case 96:  alaq        = data; break;
      case 97:  qadar       = data; break;
      case 98:  bayinah     = data; break;
      case 99:  zilzal      = data; break;
      case 100: aadiyat     = data; break;
      case 101: qaariah     = data; break;
      case 102: takasur     = data; break;
      case 103: asr         = data; break;
      case 104: humazah     = data; break;
      case 105: feel        = data; break;
      case 106: qurish      = data; break;
      case 107: maon        = data; break;
      case 108: kosar       = data; break;
      case 109: kafiron     = data; break;
      case 110: nsr         = data; break;
      case 111: masad       = data; break;
      case 112: ikhlas      = data; break;
      case 113: falq        = data; break;
      case 114: naas        = data; break;
    }
  }
}