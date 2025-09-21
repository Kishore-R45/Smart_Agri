import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  static Future<bool> requestMicrophonePermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  static Future<bool> requestStoragePermission() async {
    if (await Permission.storage.isGranted) {
      return true;
    }
    
    final status = await Permission.storage.request();
    return status.isGranted;
  }

  static Future<bool> requestPhotosPermission() async {
    if (await Permission.photos.isGranted) {
      return true;
    }
    
    final status = await Permission.photos.request();
    return status.isGranted;
  }

  static Future<bool> requestAllMediaPermissions() async {
    final cameraStatus = await requestCameraPermission();
    final microphoneStatus = await requestMicrophonePermission();
    final storageStatus = await requestStoragePermission();
    final photosStatus = await requestPhotosPermission();
    
    return cameraStatus && microphoneStatus && storageStatus && photosStatus;
  }
}