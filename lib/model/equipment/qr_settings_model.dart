class QRSetting {
  final String? size;
  final String? topText;
  final String? bottomText;

  QRSetting({
    required this.size,
    required this.topText,
    required this.bottomText,
  });

  factory QRSetting.fromJson(Map<String, dynamic> json) {
    return QRSetting(
      size: json['size'],
      topText: json['topText'],
      bottomText: json['bottomText'],
    );
  }
}
