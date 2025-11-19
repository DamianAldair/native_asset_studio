import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

Widget pickerButton(
  void Function()? onPressed, [
  void Function()? onSecondaryTap,
]) {
  final iconButton = IconButton(
    icon: const Icon(Icons.file_open_outlined),
    onPressed: onPressed,
  );
  if (onSecondaryTap == null) return iconButton;
  return GestureDetector(
    onSecondaryTap: onSecondaryTap,
    child: iconButton,
  );
}

Future<void> selectFile({
  required TextEditingController controller,
  required String dialogTitle,
}) async {
  final fileResult = await FilePicker.platform.pickFiles(
    dialogTitle: dialogTitle,
    type: FileType.image,
  );
  if (fileResult == null) return;
  controller.text = fileResult.xFiles.single.path;
}

void removePath(TextEditingController controller) => controller.text = '';
