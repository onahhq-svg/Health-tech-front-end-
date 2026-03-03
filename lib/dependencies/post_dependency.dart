import 'package:leli/data/Dio/api_service.dart';
import 'package:leli/data/repositories/post_repo.dart';
import 'package:leli/data/services/postServices/post_services.dart';
import 'package:leli/viewModel/postModel/post_view_model.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class PostDependency {
  static final List<SingleChildWidget> providers = [
    Provider<PostServices>(
      create: (context) =>
          PostServices(apiServices: context.read<ApiServices>()),
    ),
    Provider<PostRepository>(
      create: (context) =>
          PostRepository(context.read<PostServices>()),
    ),
    ChangeNotifierProvider<PostProvider>(
      create: (context) =>
          PostProvider(context.read<PostRepository>()),
    ),
  ];
}
