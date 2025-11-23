# Real-Time Sync Setup Instructions

## Quick Setup (2 minutes)

Follow these steps to complete the setup:

### Step 1: Install Dependencies

Run this command in your terminal:

```bash
flutter pub get
```

This will install the `provider` package that was added to `pubspec.yaml`.

### Step 2: Test the App

Run the app:

```bash
flutter run
```

You should see this message in the console:
```
🔥 Real-time sync initialized - Admin changes will sync automatically
```

### Step 3: Test Real-Time Sync

1. **Keep the app running**
2. **Open Firebase Console**: https://console.firebase.google.com
3. **Go to your project**: quranic-words-d3dee
4. **Navigate to**: Firestore Database
5. **Make a change**: Edit any document (e.g., add a new dua)
6. **Watch the app**: The change should appear within 1-2 seconds!

### Step 4: Check the Logs

Look for these success messages in your console:
```
✅ Hadith updated for Surah 1 (5 hadiths)
✅ Duas updated for category traveling (12 duas)
✅ Azkar updated (47 items)
```

---

## What Was Added

### New Files Created:

1. **`lib/services/firebase_sync_service.dart`**
   - Core service that handles all real-time synchronization
   - Monitors all Firestore collections
   - Updates Hive cache automatically
   - Notifies UI when changes occur

2. **`lib/widgets/sync_builder.dart`**
   - Helper widgets for easy implementation
   - `SyncBuilder` - Wraps UI that needs to auto-update
   - `SyncStatusIndicator` - Shows connection status
   - Extensions for easy access to sync service

3. **`lib/EXAMPLE_SYNC_IMPLEMENTATION.dart`**
   - 5 complete examples showing different implementation patterns
   - Copy-paste ready code
   - Covers all common scenarios

4. **`REALTIME_SYNC_GUIDE.md`**
   - Complete documentation
   - Step-by-step Firebase Console guide
   - Troubleshooting section
   - Performance and security notes

5. **`SETUP_INSTRUCTIONS.md`** (this file)
   - Quick setup steps

### Modified Files:

1. **`pubspec.yaml`**
   - Added `provider: ^6.1.1` for state management

2. **`lib/main.dart`**
   - Imported Provider and FirebaseSyncService
   - Wrapped app with ChangeNotifierProvider
   - Initialized sync service on app start

---

## How to Use in Your Screens

### Option 1: Wrap with SyncBuilder (Easiest)

```dart
import 'package:quranic_words/widgets/sync_builder.dart';

class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SyncBuilder(
        builder: (context) {
          final data = Hive.box('my_box').values.toList();
          return ListView.builder(...);
        },
      ),
    );
  }
}
```

### Option 2: Add Status Indicator

```dart
Column(
  children: [
    SyncStatusIndicator(), // Shows when offline/syncing
    Expanded(child: YourContent()),
  ],
)
```

### Option 3: Add Refresh Button

```dart
import 'package:quranic_words/widgets/sync_builder.dart';

IconButton(
  icon: Icon(Icons.refresh),
  onPressed: () => context.forceRefresh(),
)
```

---

## Testing Checklist

- [ ] Run `flutter pub get`
- [ ] Run the app successfully
- [ ] See sync initialization message in console
- [ ] Make a change in Firebase Console
- [ ] Verify change appears in app within 1-2 seconds
- [ ] Test offline mode (turn off internet)
- [ ] Verify app still works with cached data
- [ ] Turn internet back on and verify sync resumes

---

## Next Steps

1. **Read the full guide**: Open `REALTIME_SYNC_GUIDE.md`
2. **Check examples**: Review `EXAMPLE_SYNC_IMPLEMENTATION.dart`
3. **Update your screens**: Add SyncBuilder to existing screens
4. **Test thoroughly**: Try different data changes
5. **Train your team**: Show admins how to use Firebase Console

---

## Common Issues

### Issue: "Provider not found"
**Solution**: Make sure you ran `flutter pub get` after pulling the changes.

### Issue: Changes not appearing
**Solution**: Check Firebase rules allow read access. Run `context.forceRefresh()`.

### Issue: App crashes
**Solution**: Make sure all Hive boxes are properly initialized in `main.dart`.

---

## Need Help?

1. Check `REALTIME_SYNC_GUIDE.md` for detailed troubleshooting
2. Review examples in `EXAMPLE_SYNC_IMPLEMENTATION.dart`
3. Look for error messages in console (look for ❌ symbols)

---

**That's it! Your app now syncs in real-time with Firebase! 🎉**
