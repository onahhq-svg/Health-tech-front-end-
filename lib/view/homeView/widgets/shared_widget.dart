import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/data/models/prof_model.dart';

// Sample Data

final List<Map<String, dynamic>> kPosts = [
  {
    'id': '1',
    'author': 'Dr. Adaeze Okafor',
    'specialty': 'Cardiologist',
    'avatar': 'AO',
    'avatarColor': Color(0xFF1565C0),
    'time': '2h ago',
    'type': 'text',
    'content':
        '🫀 Heart health tip: Did you know that 30 minutes of moderate exercise 5 days a week can reduce your risk of cardiovascular disease by up to 35%? Start small — even a brisk walk counts! Remember, your heart is the engine of your body. Take care of it. #HeartHealth #Prevention',
    'likes': 248,
    'comments': 34,
    'shares': 17,
    'liked': false,
  },
  {
    'id': '2',
    'author': 'Dr. Emeka Nwosu',
    'specialty': 'Nutritionist',
    'avatar': 'EN',
    'avatarColor': Color(0xFF0288D1),
    'time': '4h ago',
    'type': 'image',
    'imageLabel': '🥗 Balanced Plate',
    'content':
        'A balanced diet doesn\'t have to be complicated. This simple visual guide shows you exactly how to portion your plate for optimal nutrition. Protein, complex carbs, healthy fats, and lots of vegetables! Save this for your next meal prep.',
    'likes': 512,
    'comments': 89,
    'shares': 203,
    'liked': true,
  },
  {
    'id': '3',
    'author': 'Dr. Ngozi Adeleke',
    'specialty': 'Psychiatrist',
    'avatar': 'NA',
    'avatarColor': Color(0xFF0097A7),
    'time': '6h ago',
    'type': 'video',
    'videoLabel': '▶ Mental Health Awareness — 5 min',
    'content':
        'Mental health is just as important as physical health. In this short video, I walk you through 3 evidence-based breathing techniques that can reduce anxiety within minutes. Practice these daily for best results. 🧠💙',
    'likes': 1203,
    'comments': 156,
    'shares': 445,
    'liked': false,
  },
  {
    'id': '4',
    'author': 'Dr. Tunde Fashola',
    'specialty': 'Pediatrician',
    'avatar': 'TF',
    'avatarColor': Color(0xFF1976D2),
    'time': '1d ago',
    'type': 'text',
    'content':
        '👶 Vaccination reminder for parents: The first year of a child\'s life is critical for immunization. Staying on schedule with vaccines protects not just your child, but the entire community through herd immunity. Talk to your pediatrician today if you have questions!',
    'likes': 874,
    'comments': 67,
    'shares': 312,
    'liked': false,
  },
];

final List<ProfModel> kProfessionals = [
  ProfModel(
    name: 'Dr. Adaeze okafor',
    speciality: 'Cardiologist',
    online: true,
    available: false,
    color: Colors.blue,
    unReadMessage: 2,
    experience: '1 years',
  ),
  ProfModel(
    name: 'Dr. Emeka Nwosu',
    speciality: 'Nutritionist',
    online: true,
    available: true,
    color: Colors.blue,
    unReadMessage: 2,
    hospital: 'HealthBridge Clinic, Abuja',
  ),
  ProfModel(
    name: 'Dr. Tunde Fashola',
    speciality: 'Pediatrician',
    online: false,
    available: false,
    color: Colors.blue,
    unReadMessage: 2,
    experience: '5 years',
  ),
  ProfModel(
    name: 'Dr. Adaeze okafor',
    speciality: 'Cardiologist',
    online: true,
    available: true,
    color: Colors.blue,
    unReadMessage: 2,
    hospital: 'HealthBridge Clinic, Abuja',
  ),
  ProfModel(
    name: 'Dr. Ngozi Adeleke',
    speciality: 'Psychiatrist',
    online: false,
    available: false,
    color: Colors.blue,
    unReadMessage: 2,
    experience: '6 years',
  ),
];

final List<ProfModel> kChats = [
  ProfModel(
    name: 'Dr. Adaeze Okafor',
    speciality: 'Cardiologist',
    online: true,
    available: true,
    color: Color(0xFFFAAAFF),
    unReadMessage: 3,
  ),
  ProfModel(
    name: 'Dr. Emake Nwosu',
    speciality: 'Nutritionist',
    online: false,
    available: true,
    color: Color(0xFFFFAABB),
    unReadMessage: 0,
  ),
];

class AnimatedCard extends StatefulWidget {
  final Widget child;
  final int index;

  const AnimatedCard({super.key, required this.child, required this.index});

  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    final delay = Duration(milliseconds: widget.index * 80);
    Future.delayed(delay, () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _fade,
    child: SlideTransition(position: _slide, child: widget.child),
  );
}

class MessageBubble extends StatelessWidget {
  final Map<String, dynamic> msg;
  final bool isUser;
  final ColorScheme cs;
  final bool isDark;

  const MessageBubble({
    required this.msg,
    required this.isUser,
    required this.cs,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.72,
        ),
        decoration: BoxDecoration(
          gradient: isUser
              ? LinearGradient(
                  colors: [cs.primary, cs.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isUser
              ? null
              : (isDark
                    ? const Color(0xFF1A2F4A)
                    : cs.primary.withOpacity(0.07)),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: isUser
                ? const Radius.circular(18)
                : const Radius.circular(4),
            bottomRight: isUser
                ? const Radius.circular(4)
                : const Radius.circular(18),
          ),
        ),
        child: Column(
          crossAxisAlignment: isUser
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Text(
              msg['text'] as String,
              style: TextStyle(
                fontSize: 14,
                height: 1.45,
                color: isUser ? Colors.white : cs.onSurface.withOpacity(0.85),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              msg['time'] as String,
              style: TextStyle(
                fontSize: 10,
                color: isUser
                    ? Colors.white.withOpacity(0.65)
                    : cs.onSurface.withOpacity(0.4),
              ),
            ),
          ],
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
        // color: Colors.blue,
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
      ...kProfessionals
          .take(4)
          .map((p) => (p.name, null, p.color)),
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
                            end: Alignment.bottomRight,
                          ),
                    color: isFirst
                        ? (isDark
                              ? const Color(0xFF1A2F4A)
                              : const Color(0xFFE3F2FD))
                        : null,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isFirst ? cs.primary : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: isFirst
                      ? Icon(Icons.add_rounded, color: cs.primary, size: 26)
                      : Center(
                          child: Text(
                            kProfessionals[i - 1].name[0],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ),
                ),
                const SizedBox(height: 4),
                Text(
                  isFirst
                      ? 'Your Story'
                      : (item.$1.split(' ')[0] +
                            ' ' +
                            (item.$1.split(' ').length > 1
                                ? item.$1.split(' ').last
                                : '')),
                  style: TextStyle(
                    fontSize: 9,
                    color: cs.onSurface.withOpacity(0.6),
                    fontWeight: FontWeight.w500,
                  ),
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
