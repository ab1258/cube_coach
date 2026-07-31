import 'package:flutter_blue_plus/flutter_blue_plus.dart';
class BleService extends ChangeNotifier {
  BluetoothDevice? dev;
  bool connected = false;
  Future<void> scanAndConnect() async {
    await FlutterBluePlus.startScan(timeout: Duration(seconds: 5));
    FlutterBluePlus.scanResults.listen((r) async {
      for (var x in r) {
        if (x.device.platformName.contains('Watch') || x.device.platformName.contains('Xiaomi')) {
          await FlutterBluePlus.stopScan();
          dev = x.device;
          await dev!.connect();
          connected = true;
          notifyListeners();
          return;
        }
      }
    });
  }
  void disconnect() { dev?.disconnect(); connected = false; notifyListeners(); }
}
