import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class KeyboardUtils {
  static void hideKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
    SystemChannels.textInput.invokeMethod('TextInput.hide');
  }
}
