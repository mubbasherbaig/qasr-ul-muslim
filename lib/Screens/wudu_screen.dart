import 'package:flutter/material.dart';
import '../Models/wudu_repo.dart';
import '../hive_data/wudu_data.dart';

class WuduScreen extends StatefulWidget {
  final String gender; // Expect "Girl" or "Boy"

  const WuduScreen({
    Key? key,
    required this.gender,
  }) : super(key: key);

  @override
  State<WuduScreen> createState() => _WuduScreenState();
}

class _WuduScreenState extends State<WuduScreen> {
  Future<WuduData?>? _wuduDataFuture;

  final List<String> girlStepImages = [
    'assets/img/boy_wudu1.png',
    'assets/img/boy_wudu1.png',
    'assets/img/boy_wudu2.png',
    'assets/img/boy_wudu3.png',
    'assets/img/boy_wudu3.png',
    'assets/img/boy_wudu5.png',
    'assets/img/boy_wudu6.png',
    'assets/img/boy_wudu7.png',
    'assets/img/boy_wudu7.png',
    'assets/img/boy_wudu8.png',
    'assets/img/boy_wudu1.png',
  ];

  final List<String> boyStepImages = [
    'assets/img/boy_wudu1.png',
    'assets/img/boy_wudu1.png',
    'assets/img/boy_wudu2.png',
    'assets/img/boy_wudu3.png',
    'assets/img/boy_wudu3.png',
    'assets/img/boy_wudu5.png',
    'assets/img/boy_wudu6.png',
    'assets/img/boy_wudu7.png',
    'assets/img/boy_wudu7.png',
    'assets/img/boy_wudu8.png',
    'assets/img/boy_wudu1.png',
  ];

  @override
  void initState() {
    super.initState();
    _initializeAndLoadData();
  }

  Future<void> _initializeAndLoadData() async {
    await WuduRepository.initializeHive();
    WuduRepository.listenForFirestoreUpdates();
    setState(() {
      _wuduDataFuture = WuduRepository.loadWuduData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDCEEA),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Wudu Steps',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF3F8), Color(0xFFFED6EF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: FutureBuilder<WuduData?>(
            future: _wuduDataFuture,
            builder: (context, snapshot) {
              if (snapshot.hasError) return _buildError("Error loading Wudu data!");
              if (snapshot.connectionState == ConnectionState.waiting) return _buildLoading();
              if (!snapshot.hasData || snapshot.data == null) return _buildError("No Wudu data found!");
              return _buildScrollableContent(snapshot.data!);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLoading() => const Center(child: CircularProgressIndicator());

  Widget _buildError(String msg) => Center(
    child: Text(msg, style: const TextStyle(fontSize: 18, color: Colors.red)),
  );

  Widget _buildScrollableContent(WuduData wuduData) {
    final steps = wuduData.steps;
    final totalItems = steps.length + 3; // header, before dua, after dua

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: totalItems,
      itemBuilder: (context, index) {
        if (index == 0) return _buildHeader(wuduData);
        if (index == 1 && wuduData.duaBefore != null) {
          return _buildDuaCard(wuduData.duaBefore!, "Dua Before Wudu");
        }
        if (index == totalItems - 1 && wuduData.duaAfter != null) {
          return _buildDuaCard(wuduData.duaAfter!, "Dua After Wudu");
        }

        final stepIndex = index - 2;
        if (stepIndex < 0 || stepIndex >= steps.length) return const SizedBox.shrink();
        final step = steps[stepIndex];

        final imageList = widget.gender == 'Girl' ? girlStepImages : boyStepImages;
        final imagePath = stepIndex < imageList.length ? imageList[stepIndex] : 'assets/images/step_default.png';

        return _buildStepCard(step, stepIndex, imagePath);
      },
    );
  }

  Widget _buildHeader(WuduData wuduData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          wuduData.titleUrdu,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.deepOrange,
            fontFamily: 'KidFont',
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                wuduData.textEnglish,
                style: const TextStyle(fontSize: 16, fontFamily: 'KidFont'),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                wuduData.textUrdu,
                style: const TextStyle(fontSize: 16, fontFamily: 'KidFont'),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildStepCard(WuduStep step, int index, String imagePath) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color.fromARGB(255, 254, 184, 246),
            Color.fromARGB(255, 194, 28, 175),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Color.fromARGB(255, 241, 168, 233),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildBadge("STEP ${index + 1}"),
              _buildBadge("WUDU"),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(imagePath, fit: BoxFit.cover),
          ),
          const SizedBox(height: 16),
          Text(
            step.urdu,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontFamily: 'KidFont',
            ),
          ),
          const SizedBox(height: 10),
          Text(
            step.english,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontFamily: 'KidFont',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDuaCard(WuduDua dua, String label) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color.fromARGB(255, 254, 184, 246),
            Color.fromARGB(255, 194, 28, 175),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          _buildBadge(label),
          const SizedBox(height: 10),
          Text(
            dua.arabic,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'Noor e Hina',
            ),
          ),
          const SizedBox(height: 8),
          Text(
            dua.urdu,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 18,
              fontFamily: 'NotoNastaliqUrdu',
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            dua.english,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontFamily: 'KidFont',
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey,
          fontFamily: 'KidFont',
        ),
      ),
    );
  }
}
