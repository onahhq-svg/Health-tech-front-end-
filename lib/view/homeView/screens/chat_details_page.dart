

import 'package:flutter/material.dart';
import 'package:leli/view/homeView/widgets/post_card.dart';
import 'package:leli/view/homeView/widgets/shared_widget.dart';

class ChatDetailPage extends StatefulWidget {
  final Map<String, dynamic> chat;
  const ChatDetailPage({super.key, required this.chat});
  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();

  final List<Map<String, dynamic>> _messages = [
    {'from': 'doctor', 'text': 'Hello! I\'ve reviewed your recent test results. Your cholesterol levels have improved significantly. Keep up the great work! 🎉', 'time': '10:00 AM'},
    {'from': 'user', 'text': 'Thank you Doctor! I\'ve been following the diet plan you gave me. Should I continue the same medication?', 'time': '10:05 AM'},
    {'from': 'doctor', 'text': 'Yes, continue the current dosage for now. Your ECG results look great! Keep up the lifestyle changes.', 'time': '10:24 AM'},
  ];

  void _send() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add({'from': 'user', 'text': text, 'time': _timeNow()});
      _ctrl.clear();
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      _scroll.animateTo(_scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    });
  }

  String _timeNow() {
    final now = DateTime.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final chat = widget.chat;

    return Scaffold(
      appBar: AppBar(
        leadingWidth: 40,
        title: Row(
          children: [
            Avatar(
                text: chat['avatar'] as String,
                color: chat['avatarColor'] as Color,
                size: 38),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(chat['name'] as String,
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: cs.onSurface)),
                Text(
                    chat['online'] == true ? '🟢 Online' : '⚫ Offline',
                    style: TextStyle(
                        fontSize: 11,
                        color: cs.onSurface.withOpacity(0.5))),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
              icon: Icon(Icons.videocam_rounded, color: cs.primary),
              onPressed: () {}),
          IconButton(
              icon: Icon(Icons.call_rounded, color: cs.primary), onPressed: () {}),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (_, i) {
                final msg = _messages[i];
                final isUser = msg['from'] == 'user';
                return MessageBubble(
                    msg: msg, isUser: isUser, cs: cs, isDark: isDark);
              },
            ),
          ),
          Container(
            color: isDark ? const Color(0xFF0F2137) : Colors.white,
            padding: EdgeInsets.only(
                left: 12,
                right: 12,
                top: 8,
                bottom: MediaQuery.of(context).viewInsets.bottom + 12),
            child: Row(
              children: [
                IconButton(
                    icon: Icon(Icons.add_circle_outline_rounded,
                        color: cs.primary),
                    onPressed: () {}),
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    onSubmitted: (_) => _send(),
                    decoration: InputDecoration(
                      hintText: 'Type a message…',
                      hintStyle: TextStyle(
                          color: cs.onSurface.withOpacity(0.4), fontSize: 14),
                      filled: true,
                      fillColor: isDark
                          ? cs.onSurface.withOpacity(0.06)
                          : cs.primary.withOpacity(0.05),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  radius: 22,
                  backgroundColor: cs.primary,
                  child: IconButton(
                      icon:
                      const Icon(Icons.send_rounded, color: Colors.white, size: 18),
                      onPressed: _send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}