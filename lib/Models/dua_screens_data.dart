import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

import '../hive_data/allah_name.dart';
import '../hive_data/azkar.dart';
import '../hive_data/dua_category.dart';
import '../hive_data/dua_item.dart';
import '../hive_data/prayer_step.dart';
import '../hive_data/rabana_dua.dart';
import '../hive_data/rabi_dua.dart';

/// Service to fetch prayer steps from Firestore and store/load from Hive.
// class PrayerStepsService {
final FirebaseFirestore _firestore = FirebaseFirestore.instance;

void listenToPrayerStepsUpdates() {
  FirebaseFirestore.instance
      .collection("prayer_steps")
      .orderBy("step_id")
      .snapshots()
      .listen((snapshot) async {
    if (snapshot.docs.isNotEmpty) {
      final updatedSteps = snapshot.docs.map((doc) {
        return PrayerStep.fromMap(doc.data(), doc.id);
      }).toList();

      // ✅ Update Hive storage with new data.
      final box = Hive.box<PrayerStep>('prayer_steps');
      await box.clear();
      await box.addAll(updatedSteps);

      print("🔄 Hive updated with new Firestore data. Count: ${updatedSteps.length}");
    }
  }, onError: (error) {
    print("❌ Firestore listener error: $error");
  });
}


Future<List<PrayerStep>> fetchPrayerSteps() async {
  // Access the typed Hive box for PrayerStep.
  final box = Hive.box<PrayerStep>('prayer_steps');

  // ✅ Load from Hive if available.
  if (box.isNotEmpty) {
    final localSteps = box.values.toList();
    print("✅ Loaded Prayer Steps from Hive: ${localSteps.length}");

    // Start listening for Firestore changes in the background
    listenToPrayerStepsUpdates();

    return localSteps;
  }

  // ✅ Fetch from Firestore if Hive is empty.
  try {
    final snapshot = await FirebaseFirestore.instance
        .collection("prayer_steps")
        .orderBy("step_id")
        .get();

    final loadedSteps = snapshot.docs.map((doc) {
      return PrayerStep.fromMap(doc.data(), doc.id);
    }).toList();

    // ✅ Save fetched data to Hive.
    await box.clear();
    await box.addAll(loadedSteps);

    print("✅ Loaded Prayer Steps from Firestore: ${loadedSteps.length}");

    // Start listening for Firestore changes.
    listenToPrayerStepsUpdates();

    return loadedSteps;
  } catch (e) {
    print("❌ Error fetching prayer steps from Firestore: $e");
    return [];
  }
}


/// Global variable to store Rabana Dua data as maps (for UI usage).
List<Map<String, String>> rabanaList = [];

Future<void> fetchRabanaData() async {
  final box = Hive.box<RabanaDua>('rabana_duas');

  if (box.isNotEmpty) {
    final sortedHiveList = box.values.toList()
      ..sort((a, b) => a.id.compareTo(b.id));

    rabanaList = sortedHiveList.map((dua) => {
      "id": dua.id.toString(),
      "arabic": dua.arabic,
      "surah_number": dua.surahNumber,
      "english_translation": dua.englishTranslation,
      "urdu_translation": dua.urduTranslation,
    }).toList();

    print("✅ Rabana data loaded from Hive.");
    return;
  }

  try {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    DocumentSnapshot snapshot = await firestore
        .collection("quranic_duas")
        .doc("rabana")
        .get(const GetOptions(source: Source.serverAndCache));

    if (!snapshot.exists || snapshot.data() == null) {
      print("❌ Firestore document does not exist!");
      return;
    }

    Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
    if (!data.containsKey("prayers")) {
      print("❌ Missing 'prayers' field in Firestore document!");
      return;
    }

    // ✅ Fix: Ensure Firestore data is converted properly
    List<Map<String, dynamic>> fetchedDuas =
    List<Map<String, dynamic>>.from(data["prayers"]);

    if (fetchedDuas.isEmpty) {
      print("⚠️ Firestore 'prayers' array is empty!");
      return;
    }

    List<RabanaDua> rabanaDuas = fetchedDuas
        .map((e) => RabanaDua.fromMap(e))
        .toList()
      ..sort((a, b) => a.id.compareTo(b.id));

    await box.clear();
    await box.addAll(rabanaDuas);

    rabanaList = rabanaDuas.map((dua) => {
      "id": dua.id.toString(),
      "arabic": dua.arabic,
      "surah_number": dua.surahNumber,
      "english_translation": dua.englishTranslation,
      "urdu_translation": dua.urduTranslation,
    }).toList();

    print("✅ Rabana Data Loaded Successfully from Firestore and saved to Hive.");
  } catch (e) {
    print("❌ Error fetching Rabana data from Firestore: $e");
  }
}

List<Map<String, String>> rabiList = [];

Future<void> fetchRabiData() async {
  final box = Hive.box<RabiDua>('rabi_duas');

  // 1) Load from Hive if available
  if (box.isNotEmpty) {
    final hiveItems = box.values.toList()..sort((a,b)=>a.id.compareTo(b.id));
    rabiList = hiveItems.map((dua) => {
      'id': dua.id.toString(),
      'surah_number': dua.surahNumber,
      'arabic': dua.arabic,
      'urdu_translation': dua.urduTranslation,
    }).toList();
    print('✅ Rabi data loaded from Hive.');
    return;
  }

  // 2) Otherwise fetch from Firestore
  try {
    final snapshot = await FirebaseFirestore.instance
        .collection('quranic_duas')
        .doc('rabi')
        .get(const GetOptions(source: Source.serverAndCache));

    if (!snapshot.exists || snapshot.data()==null) {
      print('❌ No rabi document found in Firestore!');
      return;
    }

    final data = snapshot.data()! as Map<String,dynamic>;
    if (!data.containsKey('prayers')) {
      print("❌ Missing 'prayers' array in rabi doc!");
      return;
    }

    final raw = data['prayers'] as List<dynamic>;
    if (raw.isEmpty) {
      print('⚠️ rabi/prayers is empty');
      return;
    }

    // 3) Convert each entry, using index+1 as fallback id
    final fetched = raw.asMap().entries.map((entry) {
      final idx = entry.key;
      final map = Map<String,dynamic>.from(entry.value as Map);
      final int id = map['id'] is int ? map['id'] as int : (idx + 1);
      return RabiDua(
        id:            id,
        surahNumber:   map['surah_number']   as String? ?? '',
        arabic:        map['arabic']         as String? ?? '',
        urduTranslation: map['urdu_translation'] as String? ?? '',
      );
    }).toList()
      ..sort((a,b)=>a.id.compareTo(b.id));

    // 4) Save to Hive
    await box.clear();
    await box.addAll(fetched);

    // 5) Build your view‐model list
    rabiList = fetched.map((dua) => {
      'id': dua.id.toString(),
      'surah_number': dua.surahNumber,
      'arabic': dua.arabic,
      'urdu_translation': dua.urduTranslation,
    }).toList();

    print('✅ Rabi data fetched & cached.');
  } catch (e) {
    print('❌ Error fetching Rabi data: $e');
  }
}


/// Global variable to store Allah Names as maps for UI purposes.
List<Map<String, dynamic>> namesOfAllah = [];

Future<void> fetchAllahNames(void Function() updateUI) async {
  // Access the typed Hive box for AllahName.
  final box = Hive.box<AllahName>('names_of_allah');

  // Try to load data from Hive first.
  final offlineData = box.values.toList();
  if (offlineData.isNotEmpty) {
    print("✅ Allah Names loaded from Hive.");
    namesOfAllah = offlineData.map((allah) {
      return {
        "name": allah.name,
        "english": allah.english,
        "urdu": allah.urdu,
      };
    }).toList();
    updateUI();
    return;
  }

  // If no local data, fetch from Firestore.
  try {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    DocumentSnapshot snapshot = await firestore
        .collection("attributes_of_allah")
        .doc("names_list")
        .get();

    if (!snapshot.exists || snapshot.data() == null) {
      print("❌ Firestore document does not exist!");
      return;
    }

    Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
    if (!data.containsKey("allah")) {
      print("❌ Missing 'allah' key in Firestore document!");
      return;
    }

    List<dynamic> fetchedNames = data["allah"];
    if (fetchedNames.isEmpty) {
      print("⚠️ 'allah' list is empty!");
      return;
    }

    // Convert each fetched map to an AllahName object.
    List<AllahName> fetchedAllahNames = fetchedNames
        .map((e) => AllahName.fromMap(e as Map<String, dynamic>))
        .toList();

    // Save to Hive.
    await box.clear();
    await box.addAll(fetchedAllahNames);

    namesOfAllah = fetchedAllahNames.map((allah) {
      return {
        "name": allah.name,
        "english": allah.english,
        "urdu": allah.urdu,
      };
    }).toList();

    updateUI();
    print("✅ Allah Names loaded from Firestore and saved to Hive.");
  } catch (e) {
    print("❌ Error fetching Allah Names from Firestore: $e");
  }
}

/// Global variable (if needed) for Azkar maps.
List<Azkar> azkarList = []; // Now storing List<Azkar> instead of Map<String, String>

Future<List<Azkar>> fetchAzkarData() async {
  // Access the typed Hive box for Azkar.
  final box = Hive.box<Azkar>('azkar_data');

  // ✅ Load from Hive if available
  if (box.isNotEmpty) {
    final existingAzkar = box.values.toList(); // List<Azkar>
    print("✅ Azkar loaded from Hive. Count: ${existingAzkar.length}");

    // Update global list for UI consistency
    azkarList = existingAzkar;
    return existingAzkar;
  }

  // ✅ If Hive is empty, fetch from Firestore.
  try {
    final snapshot = await FirebaseFirestore.instance
        .collection("morning_evening_azkar")
        .doc("azkar_list")
        .get();

    if (!snapshot.exists || snapshot.data() == null) {
      print("❌ Firestore doc does not exist or is null!");
      return [];
    }

    final data = snapshot.data() as Map<String, dynamic>;
    if (!data.containsKey("azkar")) {
      print("❌ Missing 'azkar' field in Firestore doc!");
      return [];
    }

    final List<dynamic> rawAzkar = data["azkar"];
    if (rawAzkar.isEmpty) {
      print("⚠️ Firestore 'azkar' array is empty!");
      return [];
    }

    // ✅ Convert Firestore data to List<Azkar>
    List<Azkar> fetchedAzkar = rawAzkar.map((item) {
      if (item is Map<String, dynamic>) {
        return Azkar.fromMap(item);
      } else {
        print("⚠️ Invalid Azkar entry: $item");
        return Azkar(arabic: "", english: "", urdu: "", repeats: "");
      }
    }).toList();

    // ✅ Save the new data to Hive.
    await box.clear();
    await box.addAll(fetchedAzkar);

    // ✅ Update the global list for UI consistency
    azkarList = fetchedAzkar;

    print("✅ Azkar data fetched from Firestore and stored in Hive. Count: ${fetchedAzkar.length}");
    return fetchedAzkar;
  } catch (e) {
    print("❌ Error fetching Azkar from Firestore: $e");
    return [];
  }
}


/// Global variables for Dua Categories and Dua Items.
List<DuaCategory> duaCategories = [];
List<DuaItem> duaList = [];

Future<void> fetchDuaData() async {
  final categoryBox = Hive.box<DuaCategory>('dua_categories');
  final duaBox = Hive.box<DuaItem>('dua_list');

  // Load from Hive if available.
  if (categoryBox.isNotEmpty && duaBox.isNotEmpty) {
    duaCategories = categoryBox.values.toList();
    duaList = duaBox.values.toList();
    print("✅ Dua data loaded from Hive.");
    return;
  }

  // If Hive is empty, fetch from Firestore.
  try {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    QuerySnapshot querySnapshot = await firestore.collection("duas").get();

    if (querySnapshot.docs.isEmpty) {
      print("❌ Firestore collection 'duas' is EMPTY!");
      throw Exception("Firestore collection 'duas' is empty!");
    }

    // Clear local lists.
    duaCategories.clear();
    duaList.clear();

    for (var doc in querySnapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      if (!data.containsKey("duas")) {
        print("❌ Missing 'duas' field in document: ${doc.id}");
        continue;
      }

      // Create a DuaCategory using the document ID.
      DuaCategory category = DuaCategory(category: doc.id);
      duaCategories.add(category);

      // For each dua, convert to DuaItem.
      List<dynamic> duas = data["duas"];
      for (var duaItem in duas) {
        DuaItem dua = DuaItem.fromMap(duaItem, doc.id);
        duaList.add(dua);
      }
    }

    // Save the fetched data to Hive.
    await categoryBox.clear();
    await duaBox.clear();
    await categoryBox.addAll(duaCategories);
    await duaBox.addAll(duaList);

    print("✅ Dua Categories Loaded: $duaCategories");
    print("✅ Dua Data Loaded Successfully: $duaList");
  } catch (e) {
    print("❌ Error fetching Dua data from Firestore: $e");
  }
}
