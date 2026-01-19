import 'package:flutter/material.dart';
import '../utils/shapes/curve_box.dart';

class Ads extends StatelessWidget {
  const Ads({
    super.key,
    required this.adLabel, required this.subA, required this.subB, this.subC = "", required this.imgPath
  });
  final String adLabel;
  final String subA;
  final String subB;
  final String subC;
  final String imgPath;

  @override
  Widget build(BuildContext context) {
    return  Column(
    children: [
      CurveBox(
        height: 400,
        child: ClipRRect(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(80), bottomRight: Radius.circular(100)),
          child: Image(
            height: 400,
            fit: BoxFit.cover,
            image: AssetImage("Assets/onboard/$imgPath")),
        ),
      ),
      SizedBox(height: 20,),
      adsText(adLabel),
      SizedBox(height: 10,),
      subAds(subA),
      subAds(subB),
      subAds(subC),
    
    ],
      );
  }
  Text adsText(String label,) => Text(label, textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),);
  Text subAds(String label,) => Text(label, textAlign: TextAlign.center,style: TextStyle(fontSize: 14, color: Colors.grey),);
}
