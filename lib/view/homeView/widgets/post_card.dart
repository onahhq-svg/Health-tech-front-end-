
import 'package:flutter/material.dart';
import 'package:leli/view/homeView/widgets/comment_card.dart';
import 'package:leli/view/homeView/widgets/shared_widget.dart';


class PostCard extends StatefulWidget {
  final Map<String, dynamic> post;
  final VoidCallback onLike;
  final int index;
  const PostCard(
      {required this.post, required this.onLike, required this.index});
  @override
  State<PostCard> createState() => PostCardState();
}

class PostCardState extends State<PostCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _likeAnim;
  late Animation<double> _likeScale;

  @override
  void initState() {
    super.initState();
    _likeAnim = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));
    _likeScale =
        TweenSequence([
          TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.4), weight: 50),
          TweenSequenceItem(tween: Tween(begin: 1.4, end: 1.0), weight: 50),
        ]).animate(CurvedAnimation(parent: _likeAnim, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _likeAnim.dispose();
    super.dispose();
  }

  void _handleLike() {
    _likeAnim.forward(from: 0);
    widget.onLike();
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedCard(
      index: widget.index,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: Row(
                children: [
                  Avatar(
                      text: post['avatar'] as String,
                      color: post['avatarColor'] as Color,
                      size: 44),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(post['author'] as String,
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: cs.onSurface)),
                        Text(
                            '${post['specialty']}  ·  ${post['time']}',
                            style: TextStyle(
                                fontSize: 12,
                                color: cs.onSurface.withOpacity(0.5))),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: cs.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('Follow',
                        style: TextStyle(
                            color: cs.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 12)),
                  ),
                ],
              ),
            ),

            // Media
            if (post['type'] == 'image')
              ImagePost(label: post['imageLabel'] as String, cs: cs),
            if (post['type'] == 'video')
              VideoPost(label: post['videoLabel'] as String, cs: cs),

            // Text
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(post['content'] as String,
                  style: TextStyle(
                      fontSize: 14,
                      height: 1.55,
                      color: cs.onSurface.withOpacity(0.85))),
            ),

            // Divider
            Divider(
                height: 20,
                thickness: 0.5,
                indent: 16,
                endIndent: 16,
                color: cs.onSurface.withOpacity(0.08)),

            // Actions
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
              child: Row(
                children: [
                  ActionBtn(
                    icon: post['liked'] == true
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    label: _formatCount(post['likes'] as int),
                    color: post['liked'] == true ? Colors.red : cs.onSurface.withOpacity(0.5),
                    onTap: _handleLike,
                    scaleAnim: _likeScale,
                  ),
                  ActionBtn(
                    icon: Icons.chat_bubble_outline_rounded,
                    label: _formatCount(post['comments'] as int),
                    color: cs.onSurface.withOpacity(0.5),
                    onTap: () => _showComments(context, post, cs, isDark),
                  ),
                  ActionBtn(
                    icon: Icons.repeat_rounded,
                    label: _formatCount(post['shares'] as int),
                    color: cs.onSurface.withOpacity(0.5),
                    onTap: () {},
                  ),
                  const Spacer(),
                  ActionBtn(
                    icon: Icons.bookmark_border_rounded,
                    label: '',
                    color: cs.onSurface.withOpacity(0.5),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatCount(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}k';
    return n.toString();
  }

  void _showComments(BuildContext context, Map<String, dynamic> post,
      ColorScheme cs, bool isDark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CommentsSheet(post: post, cs: cs, isDark: isDark),
    );
  }
}


class ImagePost extends StatelessWidget {
  final String label;
  final ColorScheme cs;
  const ImagePost({required this.label, required this.cs});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      margin: const EdgeInsets.symmetric(horizontal: 0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            cs.primary.withOpacity(0.8),
            cs.secondary.withOpacity(0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),
          Positioned(
            left: -20,
            bottom: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.image_rounded, color: Colors.white, size: 48),
                const SizedBox(height: 10),
                Text(label,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}



class Avatar extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  const Avatar(
      {required this.text, required this.color, required this.size});

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [color, color.withOpacity(0.7)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      shape: BoxShape.circle,
    ),
    child: Center(
      child: Text(text,
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: size * 0.3)),
    ),
  );
}

class SectionTitle extends StatelessWidget {
  final String title;
  final ColorScheme cs;
  const SectionTitle(this.title, this.cs);
  @override
  Widget build(BuildContext context) => Text(title,
      style: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 17,
          color: cs.onSurface));
}


class VideoPost extends StatelessWidget {
  final String label;
  final ColorScheme cs;
  const VideoPost({required this.label, required this.cs});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF0D47A1).withOpacity(0.9),
            const Color(0xFF0097A7).withOpacity(0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -40,
            bottom: -40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.play_arrow_rounded,
                      color: Colors.white, size: 36),
                ),
                const SizedBox(height: 12),
                Text(label,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}




class ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final Animation<double>? scaleAnim;
  const ActionBtn(
      {required this.icon,
        required this.label,
        required this.color,
        required this.onTap,
        this.scaleAnim});

  @override
  Widget build(BuildContext context) {
    Widget iconWidget = Icon(icon, color: color, size: 20);
    if (scaleAnim != null) {
      iconWidget = ScaleTransition(scale: scaleAnim!, child: iconWidget);
    }
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Row(
          children: [
            iconWidget,
            if (label.isNotEmpty) ...[
              const SizedBox(width: 4),
              Text(label,
                  style: TextStyle(
                      color: color, fontWeight: FontWeight.w600, fontSize: 13)),
            ],
          ],
        ),
      ),
    );
  }
}
