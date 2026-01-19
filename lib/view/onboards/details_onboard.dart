import 'package:flutter/material.dart';
import 'package:leli/core/utils/widgets/mbtn.dart';
import 'package:leli/viewModel/onboardsModel/detailsViewModel.dart';
import 'package:provider/provider.dart';

import '../../core/constant/app_colors.dart';
import '../../core/constant/strings.dart';

class DetailsOnboard extends StatefulWidget {
  const DetailsOnboard({super.key});

  @override
  State<DetailsOnboard> createState() => _DetailsOnboardState();
}

class _DetailsOnboardState extends State<DetailsOnboard> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // SystemChrome.setEnabledSystemUIMode(
    //   SystemUiMode.manual,
    //   overlays: [SystemUiOverlay.bottom]
    // );
  }

  @override
  Widget build(BuildContext context) {
    DetailsViewModel detailsView = DetailsViewModel();
    

    return Scaffold(
      backgroundColor: ColorTools.scaffoldBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Text(
                    AppText.titleHead,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  SizedBox(height: 15),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  Text(AppText.ageTitle, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                  Text(AppText.ageSubtitle),
                  SizedBox(height: 15),
                  ...detailsView.ageRanges
                      .map((range) => AgeRange(value: range))
                      .toList(),
                  SizedBox(height: 15),
                  Text(AppText.genderTitle, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                  Text(AppText.genderSub),
                  SizedBox(height: 15),
                  ...detailsView.genderRanges
                      .map((range) => GenderRange(value: range))
                      .toList(),
              
                  SizedBox(height: 10),
                 
                ]
              ),
               MButton(
                    label: AppText.start,
                    onPress: () {
                      
                      Navigator.pushNamed(context, '/signIn');
                    },
                    color: ColorTools.primary,
                    textColor: Colors.white,
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/signIn');
                    },
                    child: Text(
                      AppText.skip,
                      style: TextStyle(color: ColorTools.primary),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

class AgeRange extends StatelessWidget {
  const AgeRange({super.key, required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    return Consumer<DetailsViewModel>(
      builder: (__, provider, _) {
        final bool isSelected = provider.selectedAge == value;

        return Padding(
          padding: const EdgeInsets.only(bottom: 6.0),
          child: MButton(
            label: value,
            onPress: () => provider.select(value),
            color: isSelected ? ColorTools.buttonHover : ColorTools.defaultBtn,
            textColor: isSelected ? Colors.white : Colors.black,
          ),
        );
      },
    );
  }
}

class GenderRange extends StatelessWidget {
  const GenderRange({super.key, required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    return Consumer<DetailsViewModel>(
      builder: (__, provider, _) {
        final bool isSelected = provider.selectedGender == value;

        return Padding(
          padding: const EdgeInsets.only(bottom: 6.0),
          child: MButton(
            label: value,
            onPress: () => provider.gender(value),
            color: isSelected ? ColorTools.buttonHover : ColorTools.defaultBtn,
            textColor: isSelected ? Colors.white : Colors.black,
          ),
        );
      },
    );
  }
}
