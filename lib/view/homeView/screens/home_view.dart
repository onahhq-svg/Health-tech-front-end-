import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/view/homeView/widgets/shared_widget.dart';
import 'package:leli/viewModel/homeViewModel/navigation_model.dart';
import 'package:provider/provider.dart';

import '../widgets/post_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key,});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin{
  final GlobalKey drawerKey = GlobalKey();

  late AnimationController _headerAnim;
  final List<Map<String, dynamic>> _posts =
  kPosts.map((p) => Map<String, dynamic>.from(p)).toList();

  final ScrollController controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _headerAnim = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _headerAnim.forward();

    final provider = context.read<NavBarViewModel>();
    controller.addListener((){

      if(controller.position.userScrollDirection == ScrollDirection.reverse){
       provider.showNav();
      }else if(controller.position.userScrollDirection == ScrollDirection.forward){
        provider.hideNav();
      }
    });

  }

  @override
  void dispose() {
    _headerAnim.dispose();
    controller.dispose();
    super.dispose();
  }

  void _toggleLike(int index) {
    setState(() {
      final post = _posts[index];
      post['liked'] = !post['liked'];
      post['likes'] =
      post['liked'] ? post['likes'] + 1 : post['likes'] - 1;
    });
  }


  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        controller: controller,
        slivers: [

          SliverAppBar(
            floating: true,
            pinned: true,
            snap: true,
            backgroundColor: ColorTools.primary,
            title: SlideTransition(
              position: Tween<Offset>(
                  begin: const Offset(-0.3, 0), end: Offset.zero)
                  .animate(CurvedAnimation(
                  parent: _headerAnim, curve: Curves.easeOut)),
              child: FadeTransition(
                opacity: _headerAnim,
                child: Row(
                  children: [
                    Image(image: AssetImage('Assets/logo/logo.png'), width: 100, height: 80,),
                    const SizedBox(width: 5),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text('Your health partner', style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                          // color: cs.primary,
                          letterSpacing: -0.5,
                        ))
                      ],
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              // IconButton(
              //   icon: Icon(
              //     widget.themeMode == ThemeMode.dark
              //         ? Icons.light_mode_rounded
              //         : Icons.dark_mode_rounded,
              //     color: cs.primary,
              //   ),
              //   onPressed: widget.onToggleTheme,
              // ),
              IconButton(
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(Icons.notifications_outlined, ),
                    Positioned(
                      right: -2,
                      top: -2,
                      child: Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: const Color(0xFFF8FBFF),
                              width: 1.5),
                        ),
                      ),
                    ),
                  ],
                ),
                onPressed: () {},
              ),
              const SizedBox(width: 8),
            ],
          ),
          // SliverToBoxAdapter(
          //   child: SizedBox(
          //       height: 200,
          //       child: Text('This is SilverTo BOx Adapter')),
          // ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (ctx, i) => PostCard(
                  post: _posts[i],
                  onLike: () => _toggleLike(i),
                  index: i,
                ),
                childCount: _posts.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

}

