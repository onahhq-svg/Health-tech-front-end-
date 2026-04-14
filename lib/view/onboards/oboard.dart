import 'package:flutter/material.dart';
import 'package:leli/viewModel/onboardsModel/ads_view_model.dart';
import 'package:provider/provider.dart';
import '../../core/constant/app_colors.dart';
import '../../core/constant/strings.dart';
import '../../core/tools/adsText.dart';

class OnboardPage extends StatelessWidget {
  const OnboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    
    final adsView = context.watch<AdsViewModel>();
    
    // final index = context.watch();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(15, 60, 15, 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
             SizedBox(
               height: 560,
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.center,
                 // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Expanded(
                     child: PageView(
                      scrollDirection: Axis.horizontal,
                      controller: adsView.pageControl,
                      onPageChanged: adsView.onPageChanged,
                        children: [
                          Ads(adLabel: AppText.adsOne, subA: AppText.subOneA, subB: AppText.subOneB, subC: AppText.subOneC, imgPath: "onboard1.jpg",),
                          Ads(adLabel: AppText.adsTwo, subA: AppText.subTwoA, subB: AppText.subTwoB, subC: AppText.subTwoC, imgPath: "onborad2.jpg",),
                          Ads(adLabel: AppText.adsThree, subA: AppText.subThrB, subB: AppText.subThrC, imgPath: "onboard3.jpg",),
                        ],
                     ),
                   ),
                   //Change Page Control Container
                   Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: List.generate(3, (index) {
                        
                         final bool isSelected = adsView.currentIndex == index;
                         return Container(
                         margin: EdgeInsets.all(4),
                         width: isSelected ? 40 : 6,
                         height: 6,
                         decoration: BoxDecoration(
                           color: isSelected? Colors.blue : Colors.grey,
                           borderRadius: BorderRadius.circular(10),
                         ),
                       );}).toList(),
                     ),
                 ],
               ),
             ),
              const SizedBox(height: 70,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  //Skip Button
                  TextButton(onPressed: (){
                    adsView.skip(context); // Skip from the ads_view_model file
                  }, child: Text("Skip", style: TextStyle(color: Colors.blue),)),

                  //Next Button
                  ElevatedButton(onPressed: (){
                    // context.read<AdsViewModel>().currentIndex();
                    adsView.nextPage(context);
                  }, style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0)
                    ),
                    padding: EdgeInsets.only(left: 10.0, right: 10.0),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ), child: Text("Next")),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}



