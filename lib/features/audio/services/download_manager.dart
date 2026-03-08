import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart';

class DownloadManager {
  final Dio _dio = Dio();

  Future<bool> requestPermissions() async {
    if (Platform.isAndroid) {
      if (await Permission.storage.request().isGranted ||
          await Permission.manageExternalStorage.request().isGranted) {
        return true;
      }
      return false;
    }
    return true; // iOS handles automatically
  }

  Future<String?> downloadAudio(
      {required String url,
      required String filename,
      required Function(int, int) onProgress}) async {
    try {
      if (!await requestPermissions()) {
        debugPrint('Permissions not granted');
        return null;
      }

      Directory? appDocDir;
      if (Platform.isAndroid) {
        appDocDir = Directory('/storage/emulated/0/SpiritualInsights/Audio');
      } else {
        appDocDir = await getApplicationDocumentsDirectory();
        appDocDir = Directory('${appDocDir.path}/SpiritualInsights/Audio');
      }

      if (!await appDocDir.exists()) {
        await appDocDir.create(recursive: true);
      }

      String savePath = '${appDocDir.path}/$filename.mp3';

      await _dio.download(
        url,
        savePath,
        onReceiveProgress: onProgress,
      );

      return savePath;
    } catch (e) {
      debugPrint('Download error: $e');
      return null;
    }
  }

  Future<bool> checkFileExists(String filename) async {
    Directory? appDocDir;
    if (Platform.isAndroid) {
      appDocDir = Directory('/storage/emulated/0/SpiritualInsights/Audio');
    } else {
      appDocDir = await getApplicationDocumentsDirectory();
      appDocDir = Directory('${appDocDir.path}/SpiritualInsights/Audio');
    }

    String filePath = '${appDocDir.path}/$filename.mp3';
    return File(filePath).exists();
  }
}
