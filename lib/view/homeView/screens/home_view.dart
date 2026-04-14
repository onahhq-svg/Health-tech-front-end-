import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/core/utils/shapes/gradient_cont.dart';
import 'package:leli/data/models/AuthModels/user_details_model.dart';
import 'package:leli/viewModel/homeViewModel/home_view_model.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final GlobalKey drawerKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final home = context.watch<HomeViewModel>();

    final String imagePath = '';
    final userDetails = ProfileModel(
      name: "Adam Eze",
      username: "Maryynn Eze",
      bio:
          "This is the user bio. health and wellness. This is the user bio. health and wellness. This is the user bio. health and wellness. This is the user bio. health and wellness.",
      imageUrl: "imageUrl",
      id: 2,
      location: "lagos,Nigeria",
      status: "Member",
      interests: ["Mental health", "Fitness", "Nutrition"],
    );
    final readHome = context.read<HomeViewModel>();
    final watchHome = context.watch<HomeViewModel>();

    // final post = PostModel(title: "title", content: "content", id: 1, comments: 10, likes: 20, );
    return Scaffold(
      drawer: Drawer(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        width: 220,
        child: Column(
          children: [
            SmallGradient(
              height: 140,
              child: Center(
                child: ListTile(
                  leading: CircleAvatar(radius: 30),
                  title: Text(
                    userDetails.username,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  subtitle: Text(userDetails.status),
                ),
              ),
            ),
            const SizedBox(height: 50),
            drawerList('Profile', Icons.account_circle_outlined, () {}),
            drawerList('Your Activity', Icons.cloud_upload, () {}),
            drawerList('Trending Topics', Icons.trending_up_rounded, () {}),
            drawerList('Verify', Icons.verified_user_outlined, () {}),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              color: ColorTools.primary,
              child: Row(
                children: [
                  DrawerButton(color: Colors.white),
                  Expanded(child: searchBox()),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.mic_none_outlined, color: Colors.white),
                  ),
                ],
              ),
            ),
            //Name and Profile image section
            SizedBox(
              height: 120,
              child: Stack(
                children: [
                  SmallGradient(),
                  Positioned(
                    bottom: 10,
                    left: 15,
                    child: Row(
                      children: [
                        Container(
                          height: 90,
                          width: 90,
                          margin: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context).primaryColor,
                          ),
                          child: Icon(
                            Icons.person,
                            size: 80,
                            color: Theme.of(context).iconTheme.color,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 30, 10, 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                userDetails.username,
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineLarge,
                              ),
                              Text(userDetails.status),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 80,
                    child: SizedBox(
                      height: 30,
                      width: 30,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                          size: 15,
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: ColorTools.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            //End of Header section
            Container(
              height: 150,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    userDetails.bio,
                    textAlign: TextAlign.start,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  // const SizedBox(height: 15),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined),
                      Text(userDetails.location),
                    ],
                  ),
                  // const SizedBox(height: 15),
                  Text(
                    "Interested in ${userDetails.interests.take(4)}",
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(watchHome.sections.length, (index){
                final item = watchHome.sections[index];
                final selected = watchHome.selectSection == index;
                return CustomSelectBox(title: item, onTap: ()=> readHome.changeSection(index), selected: selected);
              })
            ),
            // Divider(color: ColorTools.primaryGrey, thickness: 3,),

            // Container(
            //   child: Text(),
            // )
          ],
        ),
      ),

    );
  }

  ListTile drawerList(String title, IconData icon, VoidCallback? onTap) =>
      ListTile(title: Text(title), leading: Icon(icon), onTap: onTap);

  Widget searchBox() {
    return SizedBox(
      height: 30,
      child: TextFormField(
        decoration: InputDecoration(
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.all(2.0),
          focusColor: Colors.yellow,
          filled: true,
          hintStyle: TextStyle(color: ColorTools.lightGrey),
          hintText: "Search drugs,diet,therapies and fitness",
          // suffixIcon: IconButton(onPressed: () {}, icon: Icon(Icons.mic_none)),
          prefixIcon: Icon(Icons.search),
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
        // color: Colors.yellow,
        child: Column(mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: selected ? TextStyle(color: ColorTools.primary): Theme.of(context).textTheme.bodyMedium,),
            selected?
            Row(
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
                    child: Divider(color: ColorTools.primary, thickness: 3,))
              ],
            ): SizedBox(height: 10,),
            // SizedBox(height: 20,)
          ],
        ),
      ),
    );
  }
}
