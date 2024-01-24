import 'package:cargo_hub/pages/orders_page/current_orders_page.dart';
import 'package:cargo_hub/pages/map_page/orders_map_page.dart';
import 'package:cargo_hub/pages/statistics_page/main_statistics_page.dart';
import 'package:cargo_hub/pages/profile_page/user_profile_page.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomeState();
}

class _HomeState extends State<HomePage> {
  final List<Widget> pages = const [
    OrdersMapPage(),
    CurrentOrdersPage(),
    UserStatisticsPage(),
    UserProfilePage()
  ];
  int selectedIndex = 0;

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
        child: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/order_map.svg',
                width: 50,
                height: 50,
              ),
              label: mapLabel,
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/current_orders.svg',
                width: 50,
                height: 50,
              ),
              label: ordersLabel,
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/statistics.svg',
                width: 50,
                height: 50,
              ),
              label: statisticLabel,
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/profile.svg',
                width: 50,
                height: 50,
              ),
              label: profileLabel,
            ),
          ],
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              if (selectedIndex == index && index == 2) {
                (pages[index] as UserStatisticsPage).back();
              }
              selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}
