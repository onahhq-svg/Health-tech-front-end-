

import 'package:flutter/material.dart';

class CommentsSheet extends StatefulWidget {
  final Map<String, dynamic> post;
  final ColorScheme cs;
  final bool isDark;
  const CommentsSheet(
      {required this.post, required this.cs, required this.isDark});
  @override
  State<CommentsSheet> createState() => CommentsSheetState();
}

class CommentsSheetState extends State<CommentsSheet> {
  final _comments = [
    {'user': 'Amara O.', 'text': 'This is so helpful! Thank you Doc 🙏', 'time': '1h ago'},
    {'user': 'Bode A.', 'text': 'I shared this with my family. Great advice!', 'time': '45m ago'},
    {'user': 'Chioma N.', 'text': 'Can you do a post about managing stress too?', 'time': '20m ago'},
  ];
  final _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cs = widget.cs;
    final isDark = widget.isDark;
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      maxChildSize: 0.92,
      minChildSize: 0.35,
      builder: (_, scrollCtrl) => Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF0F2137) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: cs.onSurface.withOpacity(0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Comments (${_comments.length})',
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: cs.onSurface)),
            ),
            Expanded(
              child: ListView.builder(
                controller: scrollCtrl,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _comments.length,
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: cs.primary.withOpacity(0.15),
                        child: Text(
                            _comments[i]['user']!.substring(0, 1),
                            style:
                            TextStyle(color: cs.primary, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(_comments[i]['user']!,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w700, fontSize: 13)),
                                const SizedBox(width: 8),
                                Text(_comments[i]['time']!,
                                    style: TextStyle(
                                        fontSize: 11,
                                        color: cs.onSurface.withOpacity(0.45))),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(_comments[i]['text']!,
                                style: TextStyle(
                                    fontSize: 13,
                                    color: cs.onSurface.withOpacity(0.8))),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                  top: 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _ctrl,
                      decoration: InputDecoration(
                        hintText: 'Write a comment…',
                        hintStyle: TextStyle(
                            color: cs.onSurface.withOpacity(0.4), fontSize: 14),
                        filled: true,
                        fillColor: isDark
                            ? cs.onSurface.withOpacity(0.08)
                            : cs.primary.withOpacity(0.06),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: cs.primary,
                    child: IconButton(
                      icon: const Icon(Icons.send_rounded,
                          color: Colors.white, size: 18),
                      onPressed: () {
                        if (_ctrl.text.trim().isNotEmpty) {
                          setState(() {
                            _comments.add({
                              'user': 'You',
                              'text': _ctrl.text.trim(),
                              'time': 'now',
                            });
                            _ctrl.clear();
                          });
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

