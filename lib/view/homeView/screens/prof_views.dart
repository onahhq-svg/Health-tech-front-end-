import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/data/models/prof_model.dart';
import 'package:leli/view/homeView/screens/chat_details_page.dart';
import 'package:leli/viewModel/postModel/post_view_model.dart';
import 'package:provider/provider.dart';

import '../widgets/shared_widget.dart';
import '../widgets/post_card.dart';

class ProfessionalsViewPage extends StatefulWidget {
  final Function(Map<String, dynamic>) onChatStart;

  const ProfessionalsViewPage({super.key, required this.onChatStart});

  @override
  State<ProfessionalsViewPage> createState() => _ProfessionalsViewPageState();
}

class _ProfessionalsViewPageState extends State<ProfessionalsViewPage> {
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final watch = context.watch<PostProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Professionals',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(110),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 10, left: 20),
                child: Image(
                  image: AssetImage('Assets/logo/logo.png'),
                  width: 100,
                  height: 100,
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    searchBox(cs, 'Search doctor and specialist', (v) {
                      context.read<PostProvider>().searchProf(v);
                    }),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 40,
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        scrollDirection: Axis.horizontal,
                        itemCount: watch.filters.length,
                        itemBuilder: (_, i) {
                          final selected = watch.filters[i] == watch.filter;
                          return GestureDetector(
                            onTap: () {
                              context.read<PostProvider>().selectSpec(i);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? cs.primary
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: selected
                                      ? cs.primary
                                      : cs.onSurface.withOpacity(0.2),
                                ),
                              ),
                              child: Text(
                                watch.filters[i],
                                style: TextStyle(
                                  color: selected
                                      ? Colors.white
                                      : cs.onSurface.withOpacity(0.6),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
        itemCount: watch.filtered.length,
        itemBuilder: (ctx, i) => AnimatedCard(
          index: i,
          child: ProfessionalCard(
            prof: watch.filtered[i],
            // onChat: () => widget.onChatStart(watch.filtered[i]),
            onChat: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatDetailPage(chat: watch.filtered[i]),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget searchBox(ColorScheme cs, String hint, Function(String)? onChanged) {
    return SizedBox(
      height: 30,
      child: TextFormField(
        onChanged: onChanged,
        cursorHeight: 10,
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search_rounded, color: cs.primary),
          hintText: hint,
          filled: true,
          fillColor: ColorTools.cardLight,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),

          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }
}

class ProfessionalCard extends StatelessWidget {
  final ProfModel prof;
  final VoidCallback onChat;

  const ProfessionalCard({super.key, required this.prof, required this.onChat});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F2137) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: cs.primary.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Avatar(text: prof.name[0], color: prof.color, size: 56),
              if (prof.available == true)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isDark ? const Color(0xFF0F2137) : Colors.white,
                        width: 2,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  prof.name,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: cs.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  prof.speciality,
                  style: TextStyle(
                    color: cs.primary,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  prof.hospital ?? '',
                  style: TextStyle(
                    color: cs.onSurface.withOpacity(0.5),
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.star_rounded, color: Colors.amber, size: 14),
                    const SizedBox(width: 3),
                    Text(
                      '${prof.rating ?? 10}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      ' (${prof.review ?? 20} reviews)',
                      style: TextStyle(
                        fontSize: 11,
                        color: cs.onSurface.withOpacity(0.45),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '• ${prof.experience ?? 'No Experience'}',
                      style: TextStyle(
                        fontSize: 11,
                        color: cs.onSurface.withOpacity(0.45),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: onChat,
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: cs.primary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.chat_bubble_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
