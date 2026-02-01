import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:my_app/features/auth/views/profile_view.dart';
import 'package:my_app/features/home/views/home_view.dart';
import 'package:my_app/features/cart/views/cart_view.dart';
import 'package:my_app/orderHistory/views/order_history_view.dart';
import 'package:my_app/shared/custom_text.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> with TickerProviderStateMixin {
  late PageController controller;
  late List<Widget> screens;
  int currentScreen = 0;

  late List<AnimationController> iconControllers;

  @override
  void initState() {
    super.initState();

    screens = [
      HomeView(),
      CartView(),
      OrderHistoryView(),
      ProfileView(),
    ];

    controller = PageController(initialPage: 0);
    iconControllers = List.generate(
      4,
      (index) => AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 300),
      ),
    );
    iconControllers[currentScreen].forward();
  }

  @override
  void dispose() {
    controller.dispose();
    for (var c in iconControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() => currentScreen = index);
    controller.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeOutExpo,
    );

    // Animate selected icon
    iconControllers[index].forward();

    // Reverse others
    for (var i = 0; i < iconControllers.length; i++) {
      if (i != index) iconControllers[i].reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        extendBody: true,
        body: PageView(
          controller: controller,
          physics: NeverScrollableScrollPhysics(),
          children: screens,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentScreen,
          onTap: _onTabTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white.withOpacity(0.9),
          showUnselectedLabels: true,
          items: [
            BottomNavigationBarItem(
              label: 'Home',
              icon: Icon(CupertinoIcons.home),
              activeIcon: AnimatedIcon(
                icon: AnimatedIcons.menu_home,
                progress: iconControllers[0],
              ),
            ),
            BottomNavigationBarItem(
              label: 'Cart',
              icon: Icon(CupertinoIcons.cart),
              activeIcon: Badge(
                label: CustomText(text: '1', size: 10),
                child: AnimatedIcon(
                  icon: AnimatedIcons.view_list,
                  progress: iconControllers[1],
                ),
              ),
            ),
            BottomNavigationBarItem(
              label: 'History',
              icon: Icon(Icons.table_bar_outlined),
              activeIcon: Icon(Icons.table_bar),
            ),
            BottomNavigationBarItem(
              label: 'Profile',
              icon: Icon(CupertinoIcons.person_alt_circle),
              activeIcon: AnimatedIcon(
                size: 20,
                icon: AnimatedIcons.arrow_menu,
                progress: iconControllers[3],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
