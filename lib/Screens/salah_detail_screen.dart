import 'package:flutter/material.dart';

import '../hive_data/prayer_step.dart';

class StepDetailScreen extends StatelessWidget {
  final PrayerStep step;

  const StepDetailScreen({Key? key, required this.step}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(step.titleEn.isNotEmpty ? step.titleEn : "Prayer Step"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image if available
            if (step.imageUrl.isNotEmpty)
              Container(
                height: 200,
                width: double.infinity,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: step.imageUrl.startsWith("http")
                    ? Image.network(step.imageUrl, fit: BoxFit.cover)
                    : Image.asset(step.imageUrl, fit: BoxFit.cover),
              ),
            const SizedBox(height: 16),
            // Urdu Title
            if (step.titleUrdu.isNotEmpty)
              Text(
                step.titleUrdu,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            const SizedBox(height: 16),
            // Arabic Text
            if (step.arabicText.isNotEmpty)
              Text(
                step.arabicText,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Amiri',
                ),
              ),
            const SizedBox(height: 16),
            // Urdu Translation
            if (step.translationUrdu.isNotEmpty)
              Text(
                step.translationUrdu,
                style: const TextStyle(fontSize: 16),
              ),
            const SizedBox(height: 16),
            // Reference
            if (step.reference.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(),
                  const Text(
                    "Reference:",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    step.reference,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            // Explanation
            if (step.explanation.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(),
                  const Text(
                    "Explanation:",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    step.explanation,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
          ],
        ),
      ),
    );
  }
}