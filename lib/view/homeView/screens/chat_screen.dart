import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/data/models/prof_model.dart';
import 'package:leli/view/homeView/screens/chat_details_page.dart';

import '../widgets/shared_widget.dart';
import '../widgets/post_card.dart';

class ChatScreenView extends StatelessWidget {
  const ChatScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Messages',
            style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 22,
            )),
        actions: [
          IconButton(
              icon: Icon(Icons.edit_rounded, color: cs.primary),
              onPressed: () {}),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          if (kChats.isEmpty)
            const Expanded(
                child: Center(child: Text('No conversations yet')))
          else
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: kChats.length,
                itemBuilder: (ctx, i) => AnimatedCard(
                  index: i,
                  child: _ChatTile(
                    chat: kChats[i],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => ChatDetailPage(chat: kChats[i])),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}





class _ChatTile extends StatelessWidget {
  final ProfModel chat;
  final VoidCallback onTap;
  const _ChatTile({required this.chat, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasUnread = (chat.unReadMessage) > 0;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Stack(
              children: [
                Avatar(
                    text: chat.name[0],
                    color: chat.color,
                    size: 52),
                if (chat.online == true)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 13,
                      height: 13,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: isDark
                                ? const Color(0xFF0A1628)
                                : const Color(0xFFF8FBFF),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(chat.name,
                          style: TextStyle(
                              fontWeight: hasUnread
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              fontSize: 15,
                              color: cs.onSurface)),
                      Text(chat.name[0],
                          style: TextStyle(
                              fontSize: 11,
                              color: hasUnread
                                  ? cs.primary
                                  : cs.onSurface.withOpacity(0.4),
                              fontWeight: hasUnread
                                  ? FontWeight.w600
                                  : FontWeight.w400)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(chat.speciality,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 13,
                                color: hasUnread
                                    ? cs.onSurface.withOpacity(0.75)
                                    : cs.onSurface.withOpacity(0.45),
                                fontWeight: hasUnread
                                    ? FontWeight.w500
                                    : FontWeight.w400)),
                      ),
                      if (hasUnread)
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                              color: cs.primary, shape: BoxShape.circle),
                          child: Center(
                            child: Text('${chat.unReadMessage}',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700)),
                          ),
                        ),
                    ],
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


