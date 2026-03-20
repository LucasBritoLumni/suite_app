// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:suite14/core/helpers/conversor/suite_conversor.dart';
import 'package:suite14/core/utils/enuns.dart';

class ModalityModel {
  final int id;
  final String title;
  final String description;
  final String key;
  final SuiteGame suiteGame;

  ModalityModel({
    required this.id,
    required this.title,
    required this.description,
    required this.suiteGame,
    required this.key,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'description': description,
      'suiteGame': suiteGame,
    };
  }

  factory ModalityModel.fromMap(Map<String, dynamic> map) {
    return ModalityModel(
      id: map['id'] ?? 0,
      title: map['nome'] ?? '',
      description: map['descricao'] ?? '',
      key: map['chave'] ?? '',
      suiteGame:
          AppConversor.convertToEnumModalities(value: map['chave']) ??
              SuiteGame.todos,
    );
  }

  String toJson() => json.encode(toMap());

  factory ModalityModel.fromJson(String source) =>
      ModalityModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
