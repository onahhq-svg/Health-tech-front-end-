import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/core/utils/shapes/gradient_cont.dart';
import 'package:leli/core/utils/widgets/read_more_text.dart';
import 'package:leli/data/models/AuthModels/user_details_model.dart';
import 'package:leli/viewModel/homeViewModel/home_view_model.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey drawerKey = GlobalKey();

  @override
  Widget build(BuildContext context) {

    final readHome = context.read<HomeViewModel>();
    final watchHome = context.watch<HomeViewModel>();

    // final post = PostModel(title: "title", content: "content", id: 1, comments: 10, likes: 20, );
    return Scaffold(
      body: SafeArea(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // PostCard(),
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

//
// drawer: Drawer(
// backgroundColor: Theme.of(context).scaffoldBackgroundColor,
// width: 220,
// child: Column(
// children: [
// SmallGradient(
// height: 140,
// child: Center(
// child: ListTile(
// leading: CircleAvatar(radius: 30),
// title: Text(
// userDetails.username,
// style: Theme.of(context).textTheme.headlineMedium,
// ),
// subtitle: Text(userDetails.status),
// ),
// ),
// ),
// const SizedBox(height: 50),
// drawerList('Profile', Icons.account_circle_outlined, () {}),
// drawerList('Your Activity', Icons.cloud_upload, () {}),
// drawerList('Trending Topics', Icons.trending_up_rounded, () {}),
// drawerList('Verify', Icons.verified_user_outlined, () {}),
// ],
// ),
// ),
