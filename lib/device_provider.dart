
import 'package:flutter/material.dart';

class DeviceProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _devices = [
    {
      'name': 'Smart Light',
      'icon': Icons.lightbulb_outline,
      'status': true,
    },
    {
      'name': 'Smart AC',
      'icon': Icons.ac_unit,
      'status': false,
    },
    {
      'name': 'Smart TV',
      'icon': Icons.tv,
      'status': true,
    },
    {
      'name': 'Wi-Fi Router',
      'icon': Icons.wifi,
      'status': true,
    },
    {
      'name': 'Smart Lock',
      'icon': Icons.lock_outline,
      'status': false,
    },
    {
      'name': 'Camera',
      'icon': Icons.videocam_outlined,
      'status': false,
    },
    {
      'name': 'Smart Speaker',
      'icon': Icons.speaker_group_outlined,
      'status': true,
    },
  ];

  List<Map<String, dynamic>> get devices => _devices;

  void toggleDevice(int index) {
    _devices[index]['status'] = !_devices[index]['status'];
    notifyListeners();
  }
}
