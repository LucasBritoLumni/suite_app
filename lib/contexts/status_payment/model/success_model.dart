import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class SuccessModel {
  String? title;
  String? value;
  String? descount;
  String? finalValue;


  SuccessModel({
    this.title,
    this.value,
    this.descount,
    this.finalValue,
  });
  

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
      'value': value,
      'descount': descount,
      'finalValue': finalValue,
    };
  }

  factory SuccessModel.fromMap(Map<String, dynamic> map) {
    return SuccessModel(
      title: map['title'] ?? '',
      value: map['value'] ?? '',
      descount: map['descount'] ?? '',
      finalValue: map['finalValue'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory SuccessModel.fromJson(String source) => SuccessModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
