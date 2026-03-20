import 'dart:convert';

class FormValue {
  String? id;
  String? value;
  String? name;

  FormValue({
    this.id,
    this.value,
    this.name,
  });

  factory FormValue.fromJson(String str) => FormValue.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory FormValue.fromMap(Map<String, dynamic> json) => FormValue(
        id: json["id"]?.toString(),
        value: json["value"]?.toString(),
        name: json["name"]?.toString(),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "value": value,
        "name": name,
      };

  Map<String, dynamic> toStatusMap() => {
    "id": id,
    "value": value,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FormValue &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          value == other.value;

  @override
  int get hashCode => id.hashCode ^ value.hashCode;

  bool isEmptyValue() {
    return id == '' && value == '' && name == '';
  }
}
