enum SuiteGame { todos, casais, bebidas, km }

enum PaymentType { credit, pix, google, apple }

enum TypeGame { raspadinha, baralho, roleta }

enum TypeCategory { euNunca, baralho, roleta }

enum StatusPayment {
  ///LOADING
  loading,
  ///PAGAMENTO APROVADO
  approved,
  ///PAGAMENTO PENDENTE
  pending,
  ///PROCESSANDO O PAGAMENTO
  inProcess,
  ///PAGAMENTO REJEITADO (PODE TENTAR NOVAMENTE)
  reject,
  ///RESUMO DO PAGAMENTO
  ressume,
  ///PAGAMENTO CANDELADO POR UMA DAS PARTES
  cancelled,
  ///PAGAMENTO DEVOLVIDO AO USUÁRIO
  refunded,
  ///PAGAMENTO AUTORIZADO MAS NÃO FOI REALIZADO
  authorized,
  ///ESTORNO FEITO NO CARTÃO DO COMPRADOR
  chargedBack,
}

// enum StatusGames{disabled, available, soon, new, upgrade}