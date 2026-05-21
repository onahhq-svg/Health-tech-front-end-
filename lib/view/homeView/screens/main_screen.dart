import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/viewModel/homeViewModel/navigation_model.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final home = context.watch<NavBarViewModel>();
    return WillPopScope(
      onWillPop: () {
        return context.read<NavBarViewModel>().willPopFunction(context);
      },
      child: Scaffold(

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: home.selectedIndex,
          selectedItemColor: ColorTools.primary,
          unselectedItemColor: Theme.of(context).iconTheme.color,
          showSelectedLabels: true,
          // backgroundColor: Colors.transparent,
          enableFeedback: true,
          type: BottomNavigationBarType.shifting,
          iconSize: 25,

          onTap: (index) {
            context.read<NavBarViewModel>().changePage(index);
          },
          items: [
            BottomNavigationBarItem(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              icon: Icon(Icons.home_outlined),
              label: 'home',
              tooltip: '2'
            ),
            const BottomNavigationBarItem(icon: Icon(Icons.people_alt_outlined), label: 'professionals'),
            // const BottomNavigationBarItem(
            //   icon: Icon(Icons.star_rate_outlined),
            //   label: '',
            // ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.message_outlined),
              label: 'chats',
            ),
            const BottomNavigationBarItem(icon: Icon(Icons.person), label: 'profile'),
          ],
        ),
        body: home.screens[home.selectedIndex],
      ),
    );
  }
}
