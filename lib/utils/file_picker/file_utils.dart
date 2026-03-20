import 'package:file_picker/file_picker.dart';

class FilePickerUtils {
  static Future<FilePickerResult?> pickSingleFile() async {
    return await FilePicker.platform.pickFiles();
  }

  static Future<FilePickerResult?> pickImage() async {
    return await FilePicker.platform.pickFiles(type: FileType.image);
  }
}