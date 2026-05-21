
import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/core/utils/widgets/read_more_text.dart';

class PostCard extends StatelessWidget {
  final String name;
  final String license;
  final String? postDetails;
  final String? postMedia;
  final String likes;
  final bool saved;
  final int comments;
  final String section;


  const PostCard({
    super.key,
    required this.name,
    required this.license,
    required this.section,
    required this.saved,
    required this.comments,
    required this.likes,
    this.postMedia,
    this.postDetails,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          color: ColorTools.cardDark,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: [BoxShadow(color: ColorTools.cardDark)]
      ),
      child: Column(
        children: [
          ListTile(
            minTileHeight: 30,
            tileColor: Colors.transparent,
            leading: CircleAvatar(),
            title: Row(
              children: [
                Text('Dr Salah Mitchell'),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: ColorTools.lightGreen,
                  ),
                  child: Text('Mental health', style: TextStyle(color: ColorTools.green, fontSize: 6.0),),
                ),
              ],
            ),
            subtitle: Row(
              children: [
                Text('professor licensed'),
                Text('post time')
              ],
            ),
            trailing: IconButton(onPressed: (){}, icon: Icon(Icons.more_horiz)),
          ),
          ReadMoreText(text: 'Post details and write up appears here'),
          Container(),
          Row(
            children: [
              Row(
                children: [
                  IconButton(onPressed: (){
                    //   setState(() {
                    //   isLiked = !isLiked;
                    // });
                  }, icon: /// isLiked? Icon(Icons.favorite):
                  Icon(Icons.favorite_border))
                ],
              ),
              Spacer(),
              IconButton(onPressed: (){}, icon: Icon(Icons.bookmark_outline))
            ],
          )
        ],
      ),
    );
  }
}
