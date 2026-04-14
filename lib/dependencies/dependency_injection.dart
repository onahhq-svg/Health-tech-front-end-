
import 'package:leli/core/utils/Helper/loader_helper.dart';
import 'package:leli/dependencies/auth_dependency.dart';
import 'package:leli/dependencies/core_dependency.dart';
import 'package:leli/dependencies/post_dependency.dart';
import 'package:leli/viewModel/AuthViewModel/otp_view_model.dart';
import 'package:leli/viewModel/homeViewModel/home_view_model.dart';
import 'package:leli/viewModel/homeViewModel/navigation_model.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../viewModel/onboardsModel/ads_view_model.dart';
import '../viewModel/onboardsModel/detailsViewModel.dart';

class AppDependencies {

  static final List<SingleChildWidget> providers =[
    ...CoreDependency.providers,
    ...PostDependency.providers,
    ...AuthDependency.providers,
    ...provides
  ];

}

final List<SingleChildWidget> provides =[
  ChangeNotifierProvider(create: (_) => LoaderHelper()),
  ChangeNotifierProvider(create: (_) => AdsViewModel()),
  ChangeNotifierProvider(create: (_) => DetailsViewModel()),
  ChangeNotifierProvider(create: (_) => OtpViewModel()),
  ChangeNotifierProvider(create: (_) => NavBarViewModel()),
  ChangeNotifierProvider(create: (_) => HomeViewModel()),

];