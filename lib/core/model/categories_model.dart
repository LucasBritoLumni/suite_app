// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CategoriesModel {
  int id;

  String quantidade;
  String nome;
  String descricao;
  //categoriaCor
  ///STATUS É PARA SABER SE O JOGO ESTÁ DIPONÍVEL, TEM DESAFIO NOVO, EM BREVE,
  String status;
  String? categoriaCor;
  String? categoriaIcone;

  ///PREMIUM É UTILIZADO PARA SABER SE ESSA CATEGORIA PRECISA DE UM NÍVEL PREMIUM
  ///PARA ACESSAR, ASSIM PODEMOS LIBERAR O JOGO SEMPRE QUE QUISERMOS
  bool premium;

  CategoriesModel({
    required this.id,
    required this.quantidade,
    required this.nome,
    required this.descricao,
    required this.status,
    this.categoriaIcone,
    this.categoriaCor,
 
    required this.premium,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'quantidade': quantidade,
      'nome': nome,
      'descricao': descricao,
      'status': status,
           'categoriaCor': categoriaCor,
      'categoriaIcone': categoriaIcone,
      'premium': premium,
    };
  }

  factory CategoriesModel.fromMap(Map<String, dynamic> map) {
    print(map);
    return CategoriesModel(
      id: map['id'] as int,
      quantidade: (map['quantidade'] ?? '').toString(),
      nome: map['nome'] ?? '',
      descricao: map['descricao'] ?? '',
      status: map['status'] ?? 'Novidade',
     categoriaIcone: map['icone'] ?? '',
      categoriaCor: map['cor'] ?? '',
      premium: map['plano'] == "FREE" ? false : true,
    );
  }

  String toJson() => json.encode(toMap());

  factory CategoriesModel.fromJson(String source) =>
      CategoriesModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'CategoriesModel(id: $id, quantidade: $quantidade, nome: $nome, descricao: $descricao, status: $status, categoriaCor: $categoriaCor, categoriaIcone: $categoriaIcone, premium: $premium)';
  }
}
