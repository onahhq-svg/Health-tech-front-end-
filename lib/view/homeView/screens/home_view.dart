import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/core/utils/shapes/gradient_cont.dart';
import 'package:leli/core/utils/widgets/read_more_text.dart';
import 'package:leli/data/models/AuthModels/user_details_model.dart';
import 'package:leli/view/homeView/widgets/shared_widget.dart';
import 'package:leli/viewModel/homeViewModel/home_view_model.dart';
import 'package:provider/provider.dart';

import '../widgets/post_card.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin{
  final GlobalKey drawerKey = GlobalKey();

  late AnimationController _headerAnim;
  final List<Map<String, dynamic>> _posts =
  kPosts.map((p) => Map<String, dynamic>.from(p)).toList();

  @override
  void initState() {
    super.initState();
    _headerAnim = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _headerAnim.forward();
  }

  @override
  void dispose() {
    _headerAnim.dispose();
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
        slivers: [
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor: isDark ? const Color(0xFF0A1628) : const Color(0xFFF8FBFF),
            title: SlideTransition(
              position: Tween<Offset>(
                  begin: const Offset(-0.3, 0), end: Offset.zero)
                  .animate(CurvedAnimation(
                  parent: _headerAnim, curve: Curves.easeOut)),
              child: FadeTransition(
                opacity: _headerAnim,
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [cs.primary, cs.secondary],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.health_and_safety_rounded,
                          color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Text('HealthPro',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 22,
                          color: cs.primary,
                          letterSpacing: -0.5,
                        )),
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
                    Icon(Icons.notifications_outlined, color: cs.primary),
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
                              color: isDark
                                  ? const Color(0xFF0A1628)
                                  : const Color(0xFFF8FBFF),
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
          SliverToBoxAdapter(
            child: StoriesRow(cs: cs, isDark: isDark),
          ),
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

  ListTile drawerList(String title, IconData icon, VoidCallback? onTap) =>
      ListTile(title: Text(title), leading: Icon(icon), onTap: onTap);

  Widget searchBox() {
    return SizedBox(
      height: 30,
      child: TextFormField(
        decoration: InputDecoration(
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.all(2.0),
          focusColor: Colors.yellow,
          filled: true,
          hintStyle: TextStyle(color: ColorTools.lightGrey),
          hintText: "Search drugs,diet,therapies and fitness",
          // suffixIcon: IconButton(onPressed: () {}, icon: Icon(Icons.mic_none)),
          prefixIcon: Icon(Icons.search),
        ),
      ),
    );
  }
}


class CustomSelectBox extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const CustomSelectBox({
    required this.title,
    required this.onTap,
    required this.selected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.bottomCenter,
        height: 50,
        padding: const EdgeInsets.all(5.0),
        margin: const EdgeInsets.only(top: 15),
        // width: 80,
        // color: Colors.yellow,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: selected
                  ? TextStyle(color: ColorTools.primary)
                  : Theme.of(context).textTheme.bodyMedium,
            ),
            selected
                ? Row(
                    children: [
                      Container(
                        height: 15.0,
                        width: 15.0,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: ColorTools.primary,
                        ),
                      ),
                      SizedBox(
                        width: 70,
                        child: Divider(color: ColorTools.primary, thickness: 3),
                      ),
                    ],
                  )
                : SizedBox(height: 10),
            // SizedBox(height: 20,)
          ],
        ),
      ),
    );
  }
}


class StoriesRow extends StatelessWidget {
  final ColorScheme cs;
  final bool isDark;
  const StoriesRow({required this.cs, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Your Story', Icons.add, cs.primary),
      ...kProfessionals.take(4).map((p) => (p['name'] as String, null, p['avatarColor'] as Color)),
    ];

    return SizedBox(
      height: 90,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (ctx, i) {
          final item = items[i];
          final isFirst = i == 0;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            child: Column(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: isFirst
                        ? null
                        : LinearGradient(
                        colors: [cs.primary, cs.secondary],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight),
                    color: isFirst
                        ? (isDark ? const Color(0xFF1A2F4A) : const Color(0xFFE3F2FD))
                        : null,
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: isFirst ? cs.primary : Colors.transparent,
                        width: 2),
                  ),
                  child: isFirst
                      ? Icon(Icons.add_rounded, color: cs.primary, size: 26)
                      : Center(
                    child: Text(
                      kProfessionals[i - 1]['avatar'] as String,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isFirst ? 'Your Story' : (item.$1.split(' ')[0] + ' ' + (item.$1.split(' ').length > 1 ? item.$1.split(' ').last : '')),
                  style: TextStyle(
                      fontSize: 9,
                      color: cs.onSurface.withOpacity(0.6),
                      fontWeight: FontWeight.w500),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
