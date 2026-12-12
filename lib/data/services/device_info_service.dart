import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfoService {
  DeviceInfoService({DeviceInfoPlugin? plugin}) : _plugin = plugin ?? DeviceInfoPlugin();

  final DeviceInfoPlugin _plugin;

  Future<String> describe() async {
    try {
      if (Platform.isAndroid) {
        final info = await _plugin.androidInfo;
        final brand = info.manufacturer.trim().isEmpty
            ? info.brand
            : info.manufacturer;
        return '$brand ${info.model} · Android ${info.version.release}';
      }
      if (Platform.isIOS) {
        final info = await _plugin.iosInfo;
        return '${info.modelName} · ${info.systemName} ${info.systemVersion}';
      }
      if (Platform.isMacOS) {
        final info = await _plugin.macOsInfo;
        return '${info.modelName} · macOS ${info.osRelease}';
      }
      return Platform.operatingSystem;
    } catch (_) {
      return 'Unknown device';
    }
  }
}
