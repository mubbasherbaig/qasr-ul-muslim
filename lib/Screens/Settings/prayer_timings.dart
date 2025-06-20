import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:adhan/adhan.dart';

class MadhabSelectionScreen extends StatefulWidget {
  @override
  _MadhabSelectionScreenState createState() => _MadhabSelectionScreenState();
}

class _MadhabSelectionScreenState extends State<MadhabSelectionScreen> {
  Madhab _selectedMadhab = Madhab.hanafi; // Default selection

  @override
  void initState() {
    super.initState();
    _loadMadhabPreference();
  }

  Future<void> _loadMadhabPreference() async {
    final prefs = await SharedPreferences.getInstance();
    String? madhab = prefs.getString('madhab');
    if (madhab != null) {
      setState(() {
        _selectedMadhab = (madhab == 'shafi') ? Madhab.shafi : Madhab.hanafi;
      });
    }
  }

  Future<void> _saveMadhabPreference(String madhab) async {
    final prefs = await SharedPreferences.getInstance();

    // Only update if the Madhab is actually changing
    if ((madhab == 'shafi' && _selectedMadhab != Madhab.shafi) ||
        (madhab == 'hanafi' && _selectedMadhab != Madhab.hanafi)) {
      await prefs.setString('madhab', madhab);
      setState(() {
        _selectedMadhab = (madhab == 'shafi') ? Madhab.shafi : Madhab.hanafi;
      });
    }

    Navigator.pop(context); // Return to settings
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select Madhab")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListTile(
            title: Text("Hanafi"),
            leading: Radio(
              value: Madhab.hanafi,
              groupValue: _selectedMadhab,
              onChanged: (value) {
                _saveMadhabPreference('hanafi');
              },
            ),
          ),
          ListTile(
            title: Text("Shafi"),
            leading: Radio(
              value: Madhab.shafi,
              groupValue: _selectedMadhab,
              onChanged: (value) {
                _saveMadhabPreference('shafi');
              },
            ),
          ),
        ],
      ),
    );
  }
}
