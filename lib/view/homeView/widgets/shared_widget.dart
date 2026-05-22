
import 'package:flutter/material.dart';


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

final List<Map<String, dynamic>> kProfessionals = [
  {
    'name': 'Dr. Adaeze Okafor',
    'specialty': 'Cardiologist',
    'hospital': 'Lagos University Teaching Hospital',
    'avatar': 'AO',
    'avatarColor': Color(0xFF1565C0),
    'rating': 4.9,
    'reviews': 128,
    'available': true,
    'experience': '12 years',
  },
  {
    'name': 'Dr. Emeka Nwosu',
    'specialty': 'Nutritionist & Dietitian',
    'hospital': 'HealthBridge Clinic, Abuja',
    'avatar': 'EN',
    'avatarColor': Color(0xFF0288D1),
    'rating': 4.7,
    'reviews': 95,
    'available': true,
    'experience': '8 years',
  },
  {
    'name': 'Dr. Ngozi Adeleke',
    'specialty': 'Psychiatrist',
    'hospital': 'MindCare Centre, Ibadan',
    'avatar': 'NA',
    'avatarColor': Color(0xFF0097A7),
    'rating': 4.8,
    'reviews': 210,
    'available': false,
    'experience': '15 years',
  },
  {
    'name': 'Dr. Tunde Fashola',
    'specialty': 'Pediatrician',
    'hospital': 'Children\'s Health Institute',
    'avatar': 'TF',
    'avatarColor': Color(0xFF1976D2),
    'rating': 4.6,
    'reviews': 184,
    'available': true,
    'experience': '10 years',
  },
  {
    'name': 'Dr. Amara Obi',
    'specialty': 'Dermatologist',
    'hospital': 'SkinCare Plus, Enugu',
    'avatar': 'AO',
    'avatarColor': Color(0xFF00838F),
    'rating': 4.5,
    'reviews': 77,
    'available': true,
    'experience': '6 years',
  },
];

final List<Map<String, dynamic>> kChats = [
  {
    'name': 'Dr. Adaeze Okafor',
    'specialty': 'Cardiologist',
    'avatar': 'AO',
    'avatarColor': Color(0xFF1565C0),
    'lastMessage': 'Your ECG results look great! Keep up the lifestyle changes.',
    'time': '10:24 AM',
    'unread': 2,
    'online': true,
  },
  {
    'name': 'Dr. Emeka Nwosu',
    'specialty': 'Nutritionist',
    'avatar': 'EN',
    'avatarColor': Color(0xFF0288D1),
    'lastMessage': 'I\'ve sent you the meal plan PDF. Let me know if you have questions!',
    'time': 'Yesterday',
    'unread': 0,
    'online': false,
  },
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
        vsync: this, duration: const Duration(milliseconds: 500));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
        begin: const Offset(0, 0.08), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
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
  const MessageBubble(
      {required this.msg,
        required this.isUser,
        required this.cs,
        required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints:
        BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
        decoration: BoxDecoration(
          gradient: isUser
              ? LinearGradient(
              colors: [cs.primary, cs.secondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight)
              : null,
          color: isUser
              ? null
              : (isDark
              ? const Color(0xFF1A2F4A)
              : cs.primary.withOpacity(0.07)),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: isUser ? const Radius.circular(18) : const Radius.circular(4),
            bottomRight:
            isUser ? const Radius.circular(4) : const Radius.circular(18),
          ),
        ),
        child: Column(
          crossAxisAlignment:
          isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(msg['text'] as String,
                style: TextStyle(
                    fontSize: 14,
                    height: 1.45,
                    color: isUser
                        ? Colors.white
                        : cs.onSurface.withOpacity(0.85))),
            const SizedBox(height: 4),
            Text(msg['time'] as String,
                style: TextStyle(
                    fontSize: 10,
                    color: isUser
                        ? Colors.white.withOpacity(0.65)
                        : cs.onSurface.withOpacity(0.4))),
          ],
        ),
      ),
    );
  }
}

