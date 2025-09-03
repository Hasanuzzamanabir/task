// lib/controllers/auth/home_controller.dart

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../services/api_services.dart';
import 'chat_controller.dart';

class UploadedFile {
  final String name;
  final String path;
  final Rx<bool> isUploading;
  final Rx<bool?> wasSuccessful;

  UploadedFile(this.name, this.path)
      : isUploading = true.obs,
        wasSuccessful = Rx<bool?>(null);
}

class HomeController extends GetxController {


  final ApiService _apiService = Get.find<ApiService>();
  final ChatController chatController = Get.put(ChatController());

  var uploadedFiles = <UploadedFile>[].obs;

  void selectAndUploadFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(allowMultiple: true);

    if (result != null) {
      for (var platformFile in result.files) {
        if (platformFile.path != null) {
          final newFile = UploadedFile(platformFile.name, platformFile.path!);
          uploadedFiles.add(newFile);
          _uploadSingleFile(newFile);
        }
      }
    } else {
      print("No files selected.");
    }
  }

  Future<void> _uploadSingleFile(UploadedFile fileToUpload) async {
    try {
      final response = await _apiService.uploadFile(fileToUpload.path);
      if (response != null) {
        fileToUpload.wasSuccessful.value = true;
      } else {
        fileToUpload.wasSuccessful.value = false;
      }
    } catch (e) {
      print("Upload Controller Error for ${fileToUpload.name}: $e");
      fileToUpload.wasSuccessful.value = false;
    } finally {
      fileToUpload.isUploading.value = false;
    }
  }
}