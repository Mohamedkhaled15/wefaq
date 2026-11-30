import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

/// Live connectivity signal used by retry/resume logic.
abstract interface class NetworkInfo {
  Future<bool> get isConnected;
  Stream<bool> get onConnectivityChanged;
}

class NetworkInfoImpl implements NetworkInfo {
  NetworkInfoImpl({
    InternetConnectionChecker? connectionChecker,
    Connectivity? connectivity,
  }) : _connectionChecker = connectionChecker ?? InternetConnectionChecker(),
       _connectivity = connectivity ?? Connectivity();

  final InternetConnectionChecker _connectionChecker;
  final Connectivity _connectivity;

  @override
  Future<bool> get isConnected => _connectionChecker.hasConnection;

  @override
  Stream<bool> get onConnectivityChanged {
    return _connectivity.onConnectivityChanged
        .asyncMap((_) => _connectionChecker.hasConnection)
        .distinct();
  }
}
