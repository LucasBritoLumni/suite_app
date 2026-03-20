import 'dart:convert';

import 'package:suite14/contexts/partida/model/sentencas_model.dart';
import 'package:suite14/core/helpers/conversor/suite_conversor.dart';
import 'package:suite14/core/utils/enuns.dart';

class RodadaModel {
  int jogoId;
  String jogoNome;
  TypeGame jogoChave;
  List<InterationModel>? interacoes;
  RodadaModel({
    required this.jogoId,
    required this.jogoNome,
    required this.jogoChave,
    this.interacoes,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jogoId': jogoId,
      'jogoNome': jogoNome,
      'jogoChave': jogoChave,
      
      'interacoes': interacoes!.map((x) => x.toMap()).toList(),
    };
  }

  factory RodadaModel.fromMap(Map<String, dynamic> map) {
    return RodadaModel(
      jogoId: map['jogoId'] ?? 0,
      jogoNome: map['jogoNome'] ?? "",
      jogoChave:
          AppConversor.toEnumTypeGame(type: map['jogoChave'] ?? 'BARALHO'),
      interacoes:  map['interacoes'] != null
          ? (map['interacoes'] as List).map((item) {
              return InterationModel.fromMap(item);
            }).toList()
          : [],
    );
  }

  String toJson() => json.encode(toMap());

  factory RodadaModel.fromJson(String source) =>
      RodadaModel.fromMap(json.decode(source) as Map<String, dynamic>);
}

class InterationModel {
  String? executor;
  String? receptor;
  SentencasModel? sentenca;
  InterationModel({
    this.executor,
    this.receptor,
    this.sentenca,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executor': executor,
      'receptor': receptor,
      'sentenca': sentenca?.toMap(),
    };
  }

  factory InterationModel.fromMap(Map<String, dynamic> map) {
    return InterationModel(
      executor: map['executor'] ?? '',
      receptor: map['receptor'] ?? '',
      sentenca: map['sentenca'] != null
          ? SentencasModel.fromMap(map['sentenca'] as Map<String, dynamic>)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory InterationModel.fromJson(String source) =>
      InterationModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
















// // ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'dart:convert';

// import 'package:suite14/contexts/partida/model/sentencas_model.dart';
// import 'package:suite14/core/helpers/conversor/suite_conversor.dart';
// import 'package:suite14/core/utils/enuns.dart';

// class RodadaModel {
//   int jogoId;
//   String jogoNome;
//   TypeGame? tipo;
//   List<Partida2Model> interacoes;
  
//   RodadaModel({
//     required this.jogoId,
//     required this.jogoNome,
//     this.tipo,
//     required this.interacoes,
//   });

//   // tipo: AppConversor.toEnumTypeGame(type: map['jogoChave'] ?? 'BARALHO'),

//   Map<String, dynamic> toMap() {
//     return <String, dynamic>{
//       'jogoId': jogoId,
//       'jogoNome': jogoNome,
//       'tipo': tipo,
//       'interacoes': interacoes.map((x) => x.toMap()).toList(),
//     };
//   }

//   factory RodadaModel.fromMap(Map<String, dynamic> map) {
//     return RodadaModel(
//       jogoId: map['jogoId'] ?? 0,
//       jogoNome: map['jogoNome'] ?? "",
//       tipo: AppConversor.toEnumTypeGame(type: map['jogoChave'] ?? 'BARALHO'),
//       interacoes:  map['interacoes'] != null
//           ? (map['interacoes'] as List).map((item) {
//               return Partida2Model.fromMap(item);
//             }).toList()
//           : [],
//     );
//   }

//   String toJson() => json.encode(toMap());

//   factory RodadaModel.fromJson(String source) =>
//       RodadaModel.fromMap(json.decode(source) as Map<String, dynamic>);
// }

// class Partida2Model {
//   String? executor;
//   String? receptor;
//   List<SentencasModel>? sentencas;

//   Partida2Model({
//     this.executor,
//     this.receptor,
//     this.sentencas,
//   });

//   Map<String, dynamic> toMap() {
//     return <String, dynamic>{
//       'executor': executor,
//       'receptor': receptor,
//       'sentencas': sentencas!.map((x) => x.toMap()).toList(),
//     };
//   }

//   factory Partida2Model.fromMap(Map<String, dynamic> map) {
//     return Partida2Model(
//       executor: map['executor'] != null ? map['executor'] ?? "" : '',
//       receptor: map['receptor'] != null ? map['receptor'] ?? "" : '',
//       sentencas: map['sentenca'] != null
//           ? (map['sentenca'] as List).map((item) {
//               return SentencasModel.fromMap(item);
//             }).toList()
//           : [],
//     );
//   }

//   String toJson() => json.encode(toMap());

//   factory Partida2Model.fromJson(String source) =>
//       Partida2Model.fromMap(json.decode(source) as Map<String, dynamic>);
// }
