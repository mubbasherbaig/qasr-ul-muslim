import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:quranic_words/Screens/Home/dua_home.dart';
import 'package:quranic_words/Screens/Home/hadith_home.dart';
import 'package:quranic_words/Screens/Home/quran_home.dart';
import 'package:quranic_words/Screens/Home/settings_home.dart';
import 'package:quranic_words/Screens/Home/time_home_screen.dart';
import 'package:quranic_words/constants.dart';

import '../../Widgets/my_app_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String hijriDate = HijriCalendar.now().toFormat("dd, MMMM yyyy");
  int selectedIndex = 2;

  // PageController for swiping between pages.
  final PageController _pageController = PageController(initialPage: 2);

  // List of pages for the PageView.
  final List<Widget> pages = const [
    QuranHomeScreen(),
    HadithHomeScreen(),
    TimeHomeScreen(),
    DuaHomeScreen(),
    SettingsHomeScreen(),
  ];

  // When tapping a bottom navigation item, animate to that page.
  void onItemTapped(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 100),
      curve: Curves.ease,
    );
  }

  // When the page is changed via swiping, update the selected index.
  void onPageChanged(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(size.height * 0.1),
        child: MyAppBar(index: selectedIndex), // pass the selected index if needed
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: onPageChanged,
        children: pages,
      ),
      bottomNavigationBar: Container(
        height: size.height * 0.08,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(
              index: 0,
              selectedIcon: 'assets/img/iconquran.png',
              unselectedIcon: 'assets/img/grayquran.png',
            ),
            _buildNavItem(
              index: 1,
              selectedIcon: 'assets/img/iconhadith.png',
              unselectedIcon: 'assets/img/grayhadith.png',
            ),
            _buildCenterNavItem(
              index: 2,
              image: 'assets/img/logo.png',
            ),
            _buildNavItem(
              index: 3,
              selectedIcon: 'assets/img/icondua.png',
              unselectedIcon: 'assets/img/graydua.png',
            ),
            _buildNavItem(
              index: 4,
              // For the last item, you can switch the image based on a condition (e.g., sgender)
              selectedIcon: sgender == 'Girl'
                  ? 'assets/img/girl.png'
                  : 'assets/img/boy.png',
              unselectedIcon: sgender == 'Girl'
                  ? 'assets/img/graygirl.png'
                  : 'assets/img/grayboy.png',
            ),
          ],
        ),
      ),
    );
  }

  // Widget for normal navigation items.
  Widget _buildNavItem({
    required int index,
    required String selectedIcon,
    required String unselectedIcon,
  }) {
    Size size = MediaQuery.of(context).size;
    return InkWell(
      onTap: () => onItemTapped(index),
      child: Container(
        width: size.width * 0.15,
        height: double.infinity,
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: selectedIndex == index ? torquise : transparent,
              width: 4,
            ),
          ),
        ),
        child: Padding(
          padding: selectedIndex == index
              ? EdgeInsets.zero
              : EdgeInsets.all(size.height * 0.008),
          child: Image.asset(
            selectedIndex == index ? selectedIcon : unselectedIcon,
          ),
        ),
      ),
    );
  }

  // Widget for the center navigation item.
  Widget _buildCenterNavItem({
    required int index,
    required String image,
  }) {
    Size size = MediaQuery.of(context).size;
    return InkWell(
      onTap: () => onItemTapped(index),
      child: Container(
        width: size.width * 0.18,
        height: size.width * 0.18,
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(500),
          border: Border.all(
            color: selectedIndex == index ? torquise : transparent,
            width: 3.5,
          ),
          image: DecorationImage(
            image: AssetImage(image),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
