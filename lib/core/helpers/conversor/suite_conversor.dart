import 'package:flutter/widgets.dart';
import 'package:suite14/core/components/baralho/suite_baralho.dart';
import 'package:suite14/core/components/raspadinha/suite_raspadinha.dart';
import 'package:suite14/core/components/roleta/suite_roleta.dart';
import 'package:suite14/core/utils/enuns.dart';

class AppConversor {
  // static String convertCategoryInDescription({required String value}) {
  //   // if (value.toLowerCase().contains('eu nunca')) {
  //   //   return 'Todas as pessoas que já passaram pela situação descrita devem beber, tire essa carta para começar.';
  //   // } else {
  //   //   return 'Escolha uma das cartas do baralho para jogar. Descarte arrastando para um dos lados. Mas lembre-se, depois de descartar,  você não pode mais voltar atrás';
  //   // }
  // }

  static convertTipoGameToString({required String value}) {
    switch (value) {
      case 'ACAO':
        return '';
      case 'INTERACAO':
        return 'O que fazer?';
      case 'PRENDA':
        return 'PRENDA';
      case 'DESAFIO':
        return '';
      case 'INTERACAO_DESAFIO':
        return 'O que fazer?';
      case 'LOCAL':
        return 'Onde?';
      case 'AMBIENTE':
        return 'Onde?';
      case 'ACESSORIO':
        return 'Usando';
      case 'COMBINACAO':
        return 'Enquanto';
      case 'PARTE_DO_CORPO':
        return 'Onde?';
      case 'vazio':
        return '';
      default:
        "";
    }
  }

  static convertStatusApiGameToString({required String value}) {
    switch (value) {
      case 'DISABLED':
        return 'Desabilitado';
      case 'AVAILABLE':
        return '';
      case 'SOON':
        return 'Em Breve';
      case 'NEW':
        return 'Novo jogo';
      case 'UPGRATED':
        return 'Novas cartas';

      default:
    }
  }

  static convertToEnumModalities({required String value}) {
    switch (value) {
      case 'SUITE-14':
        return SuiteGame.casais;
      case 'SUITE-51':
        return SuiteGame.bebidas;
      case 'km':
        return SuiteGame.km;
      case 'todos':
        return SuiteGame.todos;

      default:
    }
  }

  static TypeGame toEnumTypeGame({required String type}) {
    switch (type) {
      case 'RASPADINHA':
        return TypeGame.raspadinha;
      case 'BARALHO':
        return TypeGame.baralho;
      case 'ROLETA':
        return TypeGame.roleta;
      default:
        return TypeGame.baralho;
    }
  }

  static StatusPayment toEnumStatusPayment({required String type}) {
    switch (type) {
      case 'approved':
        return StatusPayment.approved;
      case 'authorized':
        return StatusPayment.authorized;
      case 'pending':
        return StatusPayment.pending;
      case 'in_process':
        return StatusPayment.inProcess;
      case 'rejected':
        return StatusPayment.reject;
      case 'cancelled':
        return StatusPayment.cancelled;
      case 'refunded':
        return StatusPayment.cancelled;
      case 'resume':
        return StatusPayment.ressume;
      default:
        return StatusPayment.loading;
    }
  }

  static StatusPayment convertCategoryToBaralho({required String type}) {
    switch (type) {
      case 'approved':
        return StatusPayment.approved;
      case 'authorized':
        return StatusPayment.authorized;
      case 'pending':
        return StatusPayment.pending;
      case 'in_process':
        return StatusPayment.inProcess;
      case 'rejected':
        return StatusPayment.reject;
      case 'cancelled':
        return StatusPayment.cancelled;
      case 'refunded':
        return StatusPayment.cancelled;
      case 'resume':
        return StatusPayment.ressume;
      default:
        return StatusPayment.loading;
    }
  }

  static Widget gameRounded({required TypeGame typeGame, required context}) {
    switch (typeGame) {
      case TypeGame.raspadinha:
        return AppRapadinha.raspadinha(context: context);

      case TypeGame.baralho:
        return AppBaralhos.baralhos(context);
      case TypeGame.roleta:
        return AppRoleta.roleta(context);
    }
  }

  static double calcularValorDaParcela(double preco, int numeroDeParcelas) {
    if (preco == 0) {
      return 0;
    } else {
      double valorDaParcela = preco;
      double i = double.parse(valorDaParcela.toString().length > 4
          ? valorDaParcela.toString().substring(0, 4)
          : valorDaParcela > 10 && valorDaParcela.toString().length > 5
              ? valorDaParcela.toString().substring(0, 5)
              : valorDaParcela.toString());

      return i;
    }
  }
}
