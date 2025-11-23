// ============================================================================
// REAL-TIME SYNC IMPLEMENTATION EXAMPLES
// ============================================================================
//
// This file contains examples showing how to implement real-time sync
// in different types of screens. Copy the relevant example to your screen.
//
// ============================================================================

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:quranic_words/widgets/sync_builder.dart';
import 'package:quranic_words/services/firebase_sync_service.dart';
import 'package:quranic_words/hive_data/azkar.dart';
import 'package:quranic_words/hive_data/dua_item.dart';
import 'package:quranic_words/hive_data/rabana_dua.dart';

// ============================================================================
// EXAMPLE 1: Simple List Screen with Real-Time Sync
// ============================================================================
// Use this pattern for screens that display a simple list from Hive

class AzkarScreenWithSync extends StatelessWidget {
  const AzkarScreenWithSync({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Azkar'),
        actions: [
          // Optional: Add refresh button
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.forceRefresh();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Refreshing...')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Show sync status at the top
          const SyncStatusIndicator(),

          // Main content with auto-refresh
          Expanded(
            child: SyncBuilder(
              builder: (context) {
                // Fetch data from Hive
                final box = Hive.box('azkar_data');
                final azkarList = box.get('azkar_list', defaultValue: <Azkar>[]) as List;

                if (azkarList.isEmpty) {
                  return const Center(
                    child: Text('No azkar available'),
                  );
                }

                // Build UI - will automatically rebuild when data changes!
                return ListView.builder(
                  itemCount: azkarList.length,
                  itemBuilder: (context, index) {
                    final azkar = azkarList[index] as Azkar;
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              azkar.arabic,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(azkar.urdu),
                            const SizedBox(height: 4),
                            Text(
                              azkar.english,
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                            if (azkar.repeats.isNotEmpty)
                              Chip(label: Text('Repeat: ${azkar.repeats}')),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// EXAMPLE 2: Screen with Multiple Data Sources
// ============================================================================
// Use this when your screen fetches from multiple Hive boxes

class DuasScreenWithSync extends StatelessWidget {
  const DuasScreenWithSync({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Duas')),
      body: SyncBuilder(
        builder: (context) {
          // Fetch from multiple boxes
          final categoryBox = Hive.box('dua_categories');
          final duaBox = Hive.box('dua_list');

          final categories = categoryBox.values.toList();

          return ListView.builder(
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              // Filter duas by category
              final categoryDuas = duaBox.values
                  .where((dua) => (dua as DuaItem).category == category.category)
                  .toList();

              return ExpansionTile(
                title: Text(category.category),
                subtitle: Text('${categoryDuas.length} duas'),
                children: categoryDuas.map((dua) {
                  final duaItem = dua as DuaItem;
                  return ListTile(
                    title: Text(duaItem.arabic),
                    subtitle: Text(duaItem.urdu),
                  );
                }).toList(),
              );
            },
          );
        },
      ),
    );
  }
}

// ============================================================================
// EXAMPLE 3: StatefulWidget with Real-Time Sync
// ============================================================================
// Use this if you need stateful features alongside sync

class HadithScreenWithSync extends StatefulWidget {
  final String surahId;

  const HadithScreenWithSync({Key? key, required this.surahId})
      : super(key: key);

  @override
  State<HadithScreenWithSync> createState() => _HadithScreenWithSyncState();
}

class _HadithScreenWithSyncState extends State<HadithScreenWithSync> {
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hadith'),
        actions: [
          // Show last sync time
          Consumer<FirebaseSyncService>(
            builder: (context, syncService, _) {
              final lastSync =
                  syncService.getLastSyncTime('hadith_${widget.surahId}');
              if (lastSync != null) {
                final diff = DateTime.now().difference(lastSync);
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Text(
                      diff.inSeconds < 60
                          ? 'Just now'
                          : '${diff.inMinutes}m ago',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                );
              }
              return const SizedBox();
            },
          ),
        ],
      ),
      body: SyncBuilder(
        builder: (context) {
          final box = Hive.box('hadith_surah_data');
          final hadithList = box.get(widget.surahId, defaultValue: []) as List;

          if (hadithList.isEmpty) {
            return const Center(child: Text('No hadith found'));
          }

          return Column(
            children: [
              // Page indicator
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('${currentPage + 1} of ${hadithList.length}'),
              ),
              // PageView that updates when data changes
              Expanded(
                child: PageView.builder(
                  itemCount: hadithList.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final hadith = hadithList[index];
                    return Card(
                      margin: const EdgeInsets.all(16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Text(hadith.textArabic),
                              const SizedBox(height: 16),
                              Text(hadith.textUrdu),
                              const SizedBox(height: 8),
                              Text('Book: ${hadith.book}'),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ============================================================================
// EXAMPLE 4: Advanced Pattern with Loading States
// ============================================================================
// Use this for production-ready screens with proper loading/error states

class RabanaDuasScreenAdvanced extends StatelessWidget {
  const RabanaDuasScreenAdvanced({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rabana Duas'),
        actions: [
          // Connection indicator
          Consumer<FirebaseSyncService>(
            builder: (context, sync, _) {
              return IconButton(
                icon: Icon(
                  sync.isConnected ? Icons.cloud_done : Icons.cloud_off,
                  color: sync.isConnected ? Colors.green : Colors.red,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        sync.isConnected
                            ? 'Connected - Real-time sync active'
                            : 'Offline - Using cached data',
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const SyncStatusIndicator(),
          Expanded(
            child: SyncBuilder(
              builder: (context) {
                final box = Hive.box('rabana_duas');
                final duasList =
                    box.get('rabana_list', defaultValue: <RabanaDua>[]) as List;

                // Loading state
                if (duasList.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text('Loading duas...'),
                      ],
                    ),
                  );
                }

                // Success state with data
                return RefreshIndicator(
                  onRefresh: () async {
                    await context.forceRefresh();
                  },
                  child: ListView.builder(
                    itemCount: duasList.length,
                    itemBuilder: (context, index) {
                      final dua = duasList[index] as RabanaDua;
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        elevation: 2,
                        child: ExpansionTile(
                          title: Text(
                            dua.arabic,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            'Surah: ${dua.surahNumber}',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Urdu Translation:',
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  Text(dua.urduTranslation),
                                  const SizedBox(height: 12),
                                  const Text(
                                    'English Translation:',
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  Text(dua.englishTranslation),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await context.forceRefresh();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Refreshed all data!')),
          );
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

// ============================================================================
// EXAMPLE 5: Custom Consumer Pattern for Complex Logic
// ============================================================================
// Use this when you need full control over sync behavior

class PrayerStepsScreenCustom extends StatelessWidget {
  const PrayerStepsScreenCustom({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<FirebaseSyncService>(
      builder: (context, syncService, child) {
        // Access all sync service features
        final isConnected = syncService.isConnected;
        final syncStatus = syncService.syncStatus;

        // Fetch data
        final box = Hive.box('prayer_steps');
        final steps = box.values.toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Prayer Steps'),
            backgroundColor: isConnected ? Colors.blue : Colors.grey,
          ),
          body: Column(
            children: [
              // Custom status banner
              if (!isConnected)
                Container(
                  width: double.infinity,
                  color: Colors.orange,
                  padding: const EdgeInsets.all(8),
                  child: const Text(
                    '⚠️ Offline - Showing cached data',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white),
                  ),
                ),

              // Content
              Expanded(
                child: steps.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.downloading, size: 48),
                            const SizedBox(height: 16),
                            Text(syncStatus),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () => syncService.forceRefreshAll(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: steps.length,
                        itemBuilder: (context, index) {
                          final step = steps[index];
                          return ListTile(
                            leading: CircleAvatar(child: Text('${index + 1}')),
                            title: Text(step.titleEn),
                            subtitle: Text(step.titleUrdu),
                            onTap: () {
                              // Show detail
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ============================================================================
// HOW TO USE THESE EXAMPLES
// ============================================================================
//
// 1. Choose the example that matches your screen type
// 2. Copy the relevant code pattern
// 3. Replace the Hive box names with yours
// 4. Customize the UI to match your design
// 5. Test by making changes in Firebase Console
//
// Remember:
// - SyncBuilder automatically rebuilds when data changes
// - Consumer gives you access to sync status
// - context.forceRefresh() triggers manual refresh
// - SyncStatusIndicator shows connection status
//
// ============================================================================
