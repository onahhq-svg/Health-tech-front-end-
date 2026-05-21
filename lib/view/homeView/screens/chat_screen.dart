import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';

class ChatScreenView extends StatelessWidget {
  const ChatScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(decoration:  BoxDecoration(
            borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(40), )
          ),),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 30,
                  margin: const EdgeInsets.all(5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Theme.of(context).cardColor,
                  ),
                  child: TextFormField(
                    decoration: InputDecoration(hintText: 'Message'),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.send, color: ColorTools.foreColor),
                style: IconButton.styleFrom(
                  backgroundColor: ColorTools.realBlue,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
