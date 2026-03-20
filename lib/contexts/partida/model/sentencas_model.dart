// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SentencasModel {
  int? id;
  int? duracao;
  String? descricao;
  String tipo;
  String? categoria;
  String? roletaBloco;
  String? categoriaCor;
  String? categoriaIcone;
  List<SentencasModel>? complementos;

  SentencasModel({
    this.id,
    this.duracao,
    this.descricao,
    required this.tipo,
    this.complementos,
    this.categoria,
    this.roletaBloco,
    this.categoriaIcone,
    this.categoriaCor,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'duracao': duracao,
      'descricao': descricao,
      'tipo': tipo,
      'categoria': categoria,
      'categoriaCor': categoriaCor,
      'categoriaIcone': categoriaIcone,
      'roletaBloco': roletaBloco,
      'complementos': complementos!.map((x) => x.toMap()).toList(),
    };
  }

  factory SentencasModel.fromMap(Map<String, dynamic> map) {
    return SentencasModel(
      id: map['id'] ?? 1000,
      duracao: map['duracao'] ?? 0,
      descricao: map['descricao'] ?? '',
      tipo: map['tipo'] ?? '',
      categoria: map['categoria'] ?? '',
      roletaBloco: map['roletaBloco'] ?? '',
      categoriaIcone: map['categoriaIcone'] ?? '',
      categoriaCor: map['categoriaCor'] ?? '',
      complementos: map['complementos'] == null ? [] : (map['complementos'] as List).map((item) {
   
        return SentencasModel.fromMap(item);
      }).toList(),
    );
  }

  String toJson() => json.encode(toMap());

  factory SentencasModel.fromJson(String source) => SentencasModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
