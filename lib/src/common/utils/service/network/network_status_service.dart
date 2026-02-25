import 'dart:async';

import 'package:ai_trainer/src/common/constant/duration_constants.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

enum NetworkStatus { offline, online }

abstract interface class INetworkStatusService {
  Stream<NetworkStatus> watchStatus();

  Future<NetworkStatus> getCurrentStatus({Duration timeout, NetworkStatus onTimeout});

  void dispose();
}

class NetworkStatusService implements INetworkStatusService {
  NetworkStatusService({InternetConnection? connection}) : _connection = connection ?? InternetConnection();

  final InternetConnection _connection;
  StreamSubscription<InternetStatus>? _subscription;
  StreamController<NetworkStatus>? _statusController;
  bool _isDisposed = false;

  @override
  Stream<NetworkStatus> watchStatus() {
    if (_isDisposed) {
      throw StateError('NetworkStatusService has been disposed');
    }

    _statusController ??= StreamController<NetworkStatus>.broadcast(
      onCancel: () {
        _subscription?.cancel();
        _subscription = null;
      },
    );

    _subscription ??= _connection.onStatusChange.listen((status) {
      if (_isDisposed || (_statusController?.isClosed ?? true)) return;
      switch (status) {
        case InternetStatus.connected:
          _statusController?.add(NetworkStatus.online);
        case InternetStatus.disconnected:
          _statusController?.add(NetworkStatus.offline);
      }
    });

    return _statusController!.stream;
  }

  @override
  Future<NetworkStatus> getCurrentStatus({
    Duration timeout = DurationConstants.networkCheckTimeout,
    NetworkStatus onTimeout = NetworkStatus.online,
  }) async {
    if (_isDisposed) {
      throw StateError('NetworkStatusService has been disposed');
    }

    final statusStream = watchStatus();
    try {
      return await statusStream.first.timeout(timeout, onTimeout: () => onTimeout);
    } on Object {
      return onTimeout;
    }
  }

  @override
  void dispose() {
    if (_isDisposed) return;

    _isDisposed = true;
    _subscription?.cancel();
    _subscription = null;
    _statusController?.close();
    _statusController = null;
  }
}
