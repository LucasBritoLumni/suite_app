// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class PlansModel {
  ///Titulo principal
  int id;

  ///Titulo principal
  String nome;

  /// TEM PROMOÇÃO ? TRUE - FALSE
  bool promo;

  /// Destaque muda as cores e estrutura do card
  bool destaque;

  /// Divide ? true - false
  bool divide;

  /// Valor original
  double valor;

  /// Valor final
  double valorVigente;

  /// Valor Promocional
  double valorPromocional;

  /// Quantidade de qtdParcelas se divide
  int qtdParcelas;

  /// Duração do plano
  int duracao;

  bool? promoFast = false;

  PlansModel({
    required this.id,
    required this.nome,
    required this.promo,
    required this.destaque,
    required this.divide,
    required this.valor,
    required this.valorVigente,
    required this.valorPromocional,
    required this.qtdParcelas,
    required this.duracao,
    required this.promoFast,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'promo': promo,
      'destaque': destaque,
      'divide': divide,
      'valor': valor,
      'valorPromocional': valorPromocional,
      'qtdParcelas': qtdParcelas,
      'duracao': duracao,
      'valorVigente': valorVigente,
      'promoFast': promoFast,
    };
  }

  factory PlansModel.fromMap(Map<String, dynamic> map) {
    return PlansModel(
      id: map['id'] ?? 0,
      nome: map['nome'] ?? '',
      promo: (map['valorPromocional'] ?? 0) > 0 ? true : false,
      destaque: map['destaque'] == "true" ? true : false,
      divide: map['qtdParcelas'] > 1 ? true : false,
      valor: map['valor'] != null
          ? map['valor'] == 0
              ? double.parse(map['valor'].toString())
              : map['valor'] ?? 50.0
          : 50.0,
      valorVigente: map['valorVigente'] != null
          ? map['valorVigente'] == 0
              ? double.parse(map['valorVigente'].toString())
              : map['valorVigente'] ?? 50.0
          : 50.0,
      valorPromocional: map['valorPromocional'] != null
          ? map['valorPromocional'] == 0
              ? double.parse(map['valorPromocional'].toString())
              : map['valorPromocional'] ?? 50.0
          : 50.0,
      duracao: map['duracao'] ?? 0,
      qtdParcelas: map['qtdParcelas'] ?? 10,
      promoFast: map['valor'] == 0 ? true : false
    );
  }

  String toJson() => json.encode(toMap());

  factory PlansModel.fromJson(String source) =>
      PlansModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
