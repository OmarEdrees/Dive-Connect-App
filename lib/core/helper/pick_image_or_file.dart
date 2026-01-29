import 'dart:io';

import 'package:dive_connect/core/helper/image_picker.dart';
import 'package:dive_connect/core/helper/select_picker_type.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

Future<void> pickFile({
    required BuildContext context,
    required Function(File) onSuccess,
    required Function(String) onError,
  }) async {
    try {
      File? selectedFile;
      await showDialog(
        context: context,
        builder: (context) => selectPickerType(
          context: context,
          onTapCamera: () async {
            selectedFile =
                await ImagePickerService.pickImage(source: ImageSource.camera);
            Navigator.pop(context);
          },
          onTapGallery: () async {
            selectedFile =
                await ImagePickerService.pickImage(source: ImageSource.gallery);
            Navigator.pop(context);
          },
        ),
      );

      if (selectedFile != null) {
        onSuccess(selectedFile!);
      } else {
        onError("No image selected");
      }
    } catch (e) {
      onError(e.toString());
    }
  }

