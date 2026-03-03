import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/data/models/AuthModels/user_details_model.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    final String imagePath ='';
    final userDetails = UserDetailsModel(name: "Adam Eze", username: "Maryynn Eze", bio: "hjdashufnv,nbuhcuaiqu,nbhcshuhjadfgujsfhyguar,nbhduhqeyn,jhsdiurf.", imageUrl: "imageUrl", id: 2, location: "lagos,Nigeria", status: "Member", interests: ["Mental health", "Fitness", "Nutrition"], );

    // final post = PostModel(title: "title", content: "content", id: 1, comments: 10, likes: 20, );
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined)),
        BottomNavigationBarItem(icon: Icon(Icons.search)),
        BottomNavigationBarItem(icon: Icon(Icons.star_rate_outlined)),
        BottomNavigationBarItem(icon: Icon(Icons.message_outlined)),
        BottomNavigationBarItem(icon: Icon(Icons.person)),
      ]),
      body: SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                color: ColorTools.primary,
                child: Row(
                  children: [
                    Drawer(backgroundColor: Colors.yellow,),
                    Expanded(child: searchBox()),
                    Icon(Icons.mic_none_outlined, color: Colors.white,)
                  ],
                ),
              ),
            ],
          ))
      // Column(
      //   children: [
      //     Stack(
      //       children: [
      //         Container(
      //           height: 100,
      //           width: MediaQuery.of(context).size.width,
      //           decoration: BoxDecoration(
      //             gradient: LinearGradient(colors: [
      //               ColorTools.primary,
      //               ColorTools.defaultBtn
      //             ], begin: Alignment.topCenter, end: Alignment.bottomCenter)
      //           ),
      //         ),
      //         Container(
      //           color: Colors.yellow,
      //         ),
      //         CircleAvatar(
      //           radius: 40,
      //           // backgroundImage: FileImage(imagePath),
      //           backgroundColor: Colors.grey,
      //           child: Icon(Icons.account_circle_outlined, size: 30,),
      //         ),
      //         Positioned(child: IconButton(onPressed: (){}, style: IconButton.styleFrom(backgroundColor: ColorTools.primary), icon: Icon(Icons.camera_alt_outlined, color: Colors.white,)))
      //       ],
      //     ),
      //     Text(userDetails.bio),
      //     Row(
      //       children: [
      //         Icon(Icons.location_on_outlined),
      //         Text(userDetails.location),
      //       ],
      //     ),
      //     Text("Interested in ${userDetails.interests}")
      //   ],
      // ),
    );
  }

  TextFormField searchBox() {
    return TextFormField(
        decoration: InputDecoration(
          fillColor: Colors.white,
          filled: true,
          hintText: "Search drugs,diet,therapies and fitness",
          suffixIcon: IconButton(onPressed: (){}, icon: Icon(Icons.mic_none)),
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.0),
            borderSide: BorderSide.none
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5.0),
              borderSide: BorderSide.none
          ),
        ),
      );
  }
}
