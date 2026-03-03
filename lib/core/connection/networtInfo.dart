import 'package:internet_connection_checker/internet_connection_checker.dart';

class NetworkInfo{
  final InternetConnectionChecker connected = InternetConnectionChecker.createInstance();

  Future<bool> hasConnected() async{
    return await connected.hasConnection;
  }
  Stream<InternetConnectionStatus> get statusChange => connected.onStatusChange;
}