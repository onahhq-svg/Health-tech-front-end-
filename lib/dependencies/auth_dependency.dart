
import 'package:leli/core/connection/networtInfo.dart';
import 'package:leli/data/Dio/api_service.dart';
import 'package:leli/data/repositories/authRepo/auth_repo.dart';
import 'package:leli/data/repositories/authRepo/reset_password_repo.dart';
import 'package:leli/viewModel/AuthViewModel/auth_provider.dart';
import 'package:leli/viewModel/AuthViewModel/reset_password_view_model.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class AuthDependency {

  static final List<SingleChildWidget> providers =[

    Provider<AuthRepository>(create: (context) => AuthRepository(
      context.read<ApiServices>(), context.read<NetworkInfo>()
    )),
    ChangeNotifierProvider<AuthProvider>(create: (context) => AuthProvider(context.read<AuthRepository>())),

    Provider<ResetPasswordRepo>(create: (context) => ResetPasswordRepo(context.read<NetworkInfo>(), context.read<ApiServices>())),

    ChangeNotifierProvider<ResetPassViewModel>(create: (context) => ResetPassViewModel()),
  ];
}