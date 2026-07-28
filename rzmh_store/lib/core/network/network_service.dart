import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class NetworkService {
  final InternetConnection _connection;

  const NetworkService(this._connection);

  Future<bool> get isConnected async {
    return await _connection.hasInternetAccess;
  }

  Stream<InternetStatus> get onStatusChange {
    return _connection.onStatusChange;
  }
}
