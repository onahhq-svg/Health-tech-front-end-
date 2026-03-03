import 'package:leli/core/connection/networtInfo.dart';
import 'package:leli/data/Dio/api_service.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class CoreDependency {
  static final List<SingleChildWidget> providers =[
    Provider<ApiServices>(create: (_)=> ApiServices()),
    Provider<NetworkInfo>(create: (_) => NetworkInfo())
  ];
}