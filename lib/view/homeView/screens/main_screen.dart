import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/viewModel/homeViewModel/navigation_model.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with SingleTickerProviderStateMixin{


  late AnimationController _fabController;
  late Animation<double> _fabAnim;

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));
    _fabAnim = CurvedAnimation(parent: _fabController, curve: Curves.elasticOut);
    _fabController.forward();
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }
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
            context.read<NavBarViewModel>().onNavTap(index, _fabController);
          },
          items: [
            BottomNavigationBarItem(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              icon: Icon(Icons.home_outlined),
              label: 'home',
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

        floatingActionButton: home.selectedIndex == 0
            ? ScaleTransition(
          scale: _fabAnim,
          child: FloatingActionButton.extended(
            onPressed: () => context.read<NavBarViewModel>().showFab(),
            // backgroundColor: cs.primary,
            foregroundColor: Colors.white,
            icon: const Icon(Icons.chat_bubble_outline_rounded),
            label: const Text('Start Chat',
                style: TextStyle(fontWeight: FontWeight.w600)),
            elevation: 6,
          ),
        )
            : null,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      ),
    );
  }
}
