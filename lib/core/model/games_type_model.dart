// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:suite14/core/helpers/conversor/suite_conversor.dart';

class GamesTypeModel {
  int id;
  String nome;
  String descricao;
  String imagem;
  String tipoDeJogo;
  String status;
  GamesTypeModel({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.imagem,
    required this.tipoDeJogo,
    required this.status,
  });


  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'descricao': descricao,
      'imagem': imagem,
      'tipoDeJogo': tipoDeJogo,
      'status': status,
    };
  }

  factory GamesTypeModel.fromMap(Map<String, dynamic> map) {
    return GamesTypeModel(
      id: map['id'] as int,
      nome: map['nome'] as String,
      descricao: map['descricao'] as String,
      imagem: map['imagem'] as String,
      tipoDeJogo: map['tipoDoJogo'] as String,
      status: AppConversor.convertStatusApiGameToString(value: map['status'] ?? ''),
    );
  }

  String toJson() => json.encode(toMap());

  factory GamesTypeModel.fromJson(String source) => GamesTypeModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
