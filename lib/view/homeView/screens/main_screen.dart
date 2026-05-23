import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
    final nav = context.watch<NavBarViewModel>();
    return WillPopScope(
      onWillPop: () {
        return context.read<NavBarViewModel>().willPopFunction(context);
      },
      child: Scaffold(

        bottomNavigationBar: Consumer<NavBarViewModel>(
          builder: (context, provider, _) {
            return AnimatedSlide(
              duration: const Duration(milliseconds: 300),
              offset: provider.showNavBar? Offset.zero: const Offset(0, 1),
              child: BottomNavigationBar(
                currentIndex: provider.selectedIndex,
                selectedItemColor: ColorTools.primary,
                unselectedItemColor: Theme.of(context).iconTheme.color,
                showSelectedLabels: true,
                backgroundColor: Colors.transparent,
                type: BottomNavigationBarType.shifting,
                iconSize: 25,

                onTap: (index) {
                  context.read<NavBarViewModel>().onNavTap(index, _fabController);
                },
                items: const [
                  BottomNavigationBarItem(
                    // backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                    icon: Icon(Icons.home_outlined),
                    label: 'home',
                  ),
                  BottomNavigationBarItem(icon: Icon(Icons.people_alt_outlined), label: 'professionals'),
                  // const BottomNavigationBarItem(
                  //   icon: Icon(Icons.star_rate_outlined),
                  //   label: '',
                  // ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.message_outlined),
                    label: 'chats',
                  ),
                  BottomNavigationBarItem(icon: Icon(Icons.person), label: 'profile', activeIcon: Icon(Icons.add)),
                ],
              ),
            );
          }
        ),
        body: nav.screens[nav.selectedIndex],

        floatingActionButton: nav.selectedIndex == 0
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
