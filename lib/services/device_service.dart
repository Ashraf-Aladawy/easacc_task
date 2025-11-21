import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';

class DeviceService extends ChangeNotifier {
  final NetworkInfo _networkInfo = NetworkInfo();

  List<BluetoothDevice> foundDevices = [];
  String? currentWifiSSID;
  StreamSubscription? _scanSub;

  DeviceService() {
    init();
  }

  Future<void> init() async {
    try {
      currentWifiSSID = await _networkInfo.getWifiName();
    } catch (_) {
      currentWifiSSID = null;
    }
    notifyListeners();
  }

  Future<void> startScan() async {
    foundDevices.clear();
    notifyListeners();

    await FlutterBluePlus.startScan(timeout: Duration(seconds: 6));

    _scanSub = FlutterBluePlus.scanResults.listen((results) {
      for (ScanResult r in results) {
        final device = r.device;

        if (!foundDevices.any((d) => d.remoteId == device.remoteId)) {
          foundDevices.add(device);
          notifyListeners();
        }
      }
    });
  }

  Future<void> stopScan() async {
    await FlutterBluePlus.stopScan();
    await _scanSub?.cancel();
  }
}
