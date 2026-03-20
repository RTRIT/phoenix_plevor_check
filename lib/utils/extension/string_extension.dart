import 'package:get/get.dart';
import 'package:phoenix_plevor_check/utils/enum/equipment_status.dart';

extension StringExtension on String {
  int parseInt({int defaultValue = 0}) {
    return int.tryParse(this) ?? defaultValue;
  }

  DateTime? parseToDate() {
    return DateTime.tryParse(this);
  }

  EquipmentStatus get equipmentStatus => equipmentStatusFromName(this);

  String hardCode() {
    if (tr != this) {
      return tr;
    }
    switch (this) {
      case 'K_162':
        return 'Re-/Assign RFID Chip successfully!';
      case 'K_163':
        return 'Make sure you have scanned the RFID chip';
      case 'K_164':
        return 'RFID Config';
      default:
        return '$this 🧨';
    }
  }

  String toFormattedHex() {
    try{
      // Split the string by underscore
      List<String> parts = split('_');

      // Ensure we have exactly two parts
      if (parts.length != 2) {
        throw FormatException('Invalid input format');
      }

      // Extract the second part which is the hexadecimal string
      String hexPart = parts[1];

      // Ensure the length of the hex string is even
      if (hexPart.length % 2 != 0) {
        throw FormatException('Hex part length is not even');
      }

      // Insert spaces every two characters
      StringBuffer formattedHex = StringBuffer();
      for (int i = 0; i < hexPart.length; i += 2) {
        if (i != 0) {
          formattedHex.write(' ');
        }
        formattedHex.write(hexPart.substring(i, i + 2));
      }

      return formattedHex.toString();
    }catch(e){
      return 'Invalid input';
    }
  }
}

extension ObjectExtensioin on Object? {
  String avoidNull() {
    if (this != null) {
      return toString();
    } else {
      return '';
    }
  }
}
