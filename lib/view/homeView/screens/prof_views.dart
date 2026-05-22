import 'package:flutter/material.dart';

import '../widgets/shared_widget.dart';
import '../widgets/post_card.dart';


class ProfessionalsViewPage extends StatefulWidget {
  final Function(Map<String, dynamic>) onChatStart;
  const ProfessionalsViewPage({super.key, required this.onChatStart});
  @override
  State<ProfessionalsViewPage> createState() => _ProfessionalsViewPageState();
}

class _ProfessionalsViewPageState extends State<ProfessionalsViewPage> {
  String _search = '';
  String _filter = 'All';
  final _filters = ['All', 'Cardiologist', 'Nutritionist', 'Psychiatrist', 'Pediatrician', 'Dermatologist'];

  List<Map<String, dynamic>> get _filtered => kProfessionals.where((p) {
    final matchSearch = p['name'].toString().toLowerCase().contains(_search.toLowerCase()) ||
        p['specialty'].toString().toLowerCase().contains(_search.toLowerCase());
    final matchFilter = _filter == 'All' ||
        p['specialty'].toString().contains(_filter);
    return matchSearch && matchFilter;
  }).toList();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Professionals',
            style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 22,
                color: cs.primary)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(110),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: TextField(
                  onChanged: (v) => setState(() => _search = v),
                  decoration: InputDecoration(
                    hintText: 'Search doctors, specialties…',
                    prefixIcon: Icon(Icons.search_rounded, color: cs.primary),
                    filled: true,
                    fillColor:
                    isDark ? cs.onSurface.withOpacity(0.06) : cs.primary.withOpacity(0.06),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none),
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              SizedBox(
                height: 40,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  scrollDirection: Axis.horizontal,
                  itemCount: _filters.length,
                  itemBuilder: (_, i) {
                    final selected = _filters[i] == _filter;
                    return GestureDetector(
                      onTap: () => setState(() => _filter = _filters[i]),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: selected ? cs.primary : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: selected
                                  ? cs.primary
                                  : cs.onSurface.withOpacity(0.2)),
                        ),
                        child: Text(_filters[i],
                            style: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : cs.onSurface.withOpacity(0.6),
                                fontWeight: FontWeight.w600,
                                fontSize: 12)),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
        itemCount: _filtered.length,
        itemBuilder: (ctx, i) => AnimatedCard(
          index: i,
          child: _ProfessionalCard(
            prof: _filtered[i],
            onChat: () => widget.onChatStart(_filtered[i]),
          ),
        ),
      ),
    );
  }
}

class _ProfessionalCard extends StatelessWidget {
  final Map<String, dynamic> prof;
  final VoidCallback onChat;
  const _ProfessionalCard({required this.prof, required this.onChat});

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
              offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Avatar(
                  text: prof['avatar'] as String,
                  color: prof['avatarColor'] as Color,
                  size: 56),
              if (prof['available'] == true)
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
                          color:
                          isDark ? const Color(0xFF0F2137) : Colors.white,
                          width: 2),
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
                Text(prof['name'] as String,
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: cs.onSurface)),
                const SizedBox(height: 2),
                Text(prof['specialty'] as String,
                    style: TextStyle(
                        color: cs.primary,
                        fontWeight: FontWeight.w500,
                        fontSize: 12)),
                const SizedBox(height: 4),
                Text(prof['hospital'] as String,
                    style: TextStyle(
                        color: cs.onSurface.withOpacity(0.5), fontSize: 11),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.star_rounded, color: Colors.amber, size: 14),
                    const SizedBox(width: 3),
                    Text('${prof['rating']}',
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 12)),
                    Text(' (${prof['reviews']} reviews)',
                        style: TextStyle(
                            fontSize: 11,
                            color: cs.onSurface.withOpacity(0.45))),
                    const SizedBox(width: 8),
                    Text('• ${prof['experience']}',
                        style: TextStyle(
                            fontSize: 11,
                            color: cs.onSurface.withOpacity(0.45))),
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
              child: const Icon(Icons.chat_bubble_rounded,
                  color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}




