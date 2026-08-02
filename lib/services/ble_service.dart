import 'package:flutter/foundation.dart';

class BleService extends ChangeNotifier {
  bool connected = false;
  // TODO: 后续接入 flutter_blue_plus 实现真机蓝牙连接
  void connect() {
    // 占位实现，不打断构建
    connected = false;
    notifyListeners();
  }

  void disconnect() {
    connected = false;
    notifyListeners();
  }
}
