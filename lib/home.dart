import 'package:cargo_hub/pages/orders_page/current_orders_page.dart';
import 'package:cargo_hub/pages/map_page/orders_map_page.dart';
import 'package:cargo_hub/pages/statistics_page/main_statistics_page.dart';
import 'package:cargo_hub/pages/profile_page/user_profile_page.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomeState();
}

class _HomeState extends State<HomePage> {
  final List<Widget> pages = const [
    UserProfilePage(),
    OrdersMapPage(),
    CurrentOrdersPage(),
    UserStatisticsPage()
  ];
  int selectedIndex = 0;

  double iconSize = navigationBarHeight * 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(10.0),
          topRight: Radius.circular(10.0),
        ),
        child: SizedBox(
          //height: navigationBarHeight,
          child: BottomNavigationBar(
            showSelectedLabels: false,
            selectedItemColor: AccentColor,
            selectedIconTheme: const IconThemeData(size: 28),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outlined),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.map_outlined),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.description_outlined),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bar_chart_outlined),
                label: '',
              ),
            ],
            currentIndex: selectedIndex,
            onTap: (index) {
              setState(() {
                if (selectedIndex == index && index == 3) {
                  (pages[index] as UserStatisticsPage).back();
                }
                selectedIndex = index;
              });
            },
          ),
        ),
      ),
    );
  }
}
