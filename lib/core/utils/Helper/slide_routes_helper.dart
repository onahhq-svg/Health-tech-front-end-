import 'package:flutter/cupertino.dart';

Route slideRoutes(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnime) => page,
    transitionsBuilder: (context, anime, secondaryAnime, child) {
      return SlideTransition(
        position: Tween(begin: Offset(1, 0), end: Offset.zero).animate(anime),
        child: child,
      );
    },
    transitionDuration: Duration(milliseconds: 300)
  );
}
