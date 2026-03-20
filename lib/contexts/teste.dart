import 'package:flutter/material.dart';
import 'package:suite14/contexts/partida/model/sentencas_model.dart';
import 'package:suite14/core/components/appbar/appbar.dart';
import 'package:suite14/core/components/baralho/suite_baralho.dart';
import 'package:suite14/core/themes/suite_themes.dart';

class Teste extends StatelessWidget {
  const Teste({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar.appBarWithAccount(onTap: () {}),
      backgroundColor: AppThemes.bgPrimary,
      body: ListView(
        children: [
          const SizedBox(
            height: 40,
          ),
          // Center(
          //   child: SizedBox(
          //     height: 400,
          //     width: 300,
          //     child: SuiteBaralhos.cardsBaralho(
          //         executor: 'TESTE',
          //         receptor: 'TESTE 2',
          //         teste: 1,
          //         durationCard: 1,
          //         model: SentencasModel.fromMap({
          //           "id": 398,
          //           "categoria": "Eu Nunca (Amigos)",
          //           "categoriaCor": "#000000",
          //           "categoriaIcone": "",
          //           "descricao": "Eu nunca tive uma mania nojenta.",
          //           "tipo": "ACAO",
          //           "duracao": 0,
          //           "roletaBloco": null,
          //           "complementos": null
          //         })),
          //   ),
          // ),
          const SizedBox(
            height: 21,
          ),
          //       Center(
          //   child: SizedBox(
          //     height: 400,
          //     width: 300,
          //     child: SuiteBaralhos.cardsBaralho(
          //         executor: 'TESTE',
          //         receptor: 'TESTE 2',
          //         teste: 1,
          //         durationCard: 1,
          //         model: SentencasModel.fromMap({
          //           "id": 398,
          //           "categoria": "Faz ou Bebe",
          //           "categoriaCor": "#c40340",
          //           "categoriaIcone": "",
          //           "descricao": "Mande uma mensagem para a EX",
          //           "tipo": "ACAO",
          //           "duracao": 0,
          //           "roletaBloco": null,
          //           "complementos": null
          //         }), context: context, onTapDuration: () {  }),
          //   ),
          // ),
          Center(
            child: SizedBox(
              height: 400,
              width: 300,
              child: AppBaralhos.cardsBaralho2(
                  executor: 'TESTE',
                  receptor: 'TESTE 2',
                  teste: 1,
                  model: SentencasModel.fromMap({
                    "id": 407,
                    "categoria": "Faz ou Bebe (Casais)",
                    "descricao":
                        "Deu Sorte! Faça a pergunta que quiser ou seu parceiro(a) bebe.",
                    "tipo": "DESAFIO",
                    "duracao": 0,
                    "roletaBloco": null,
                    "complementos": null
                  })),
            ),
          ),
          const SizedBox(
            height: 21,
          ),

          const Row(
            children: [
              
            ],
          )

          // Center(
          //   child: SizedBox(
          //     height: 400,
          //     width: 300,
          //     child: SuiteBaralhos.cardsBaralho3(
          //         executor: 'TESTE',
          //         receptor: 'TESTE 2',
          //         teste: 1,
          //         model: SentencasModel.fromMap({
          //           "id": 407,
          //           "categoria": "Faz ou Bebe (Casais)",
          //           "descricao":
          //               "Deu Sorte! Faça a pergunta que quiser ou seu parceiro(a) bebe.",
          //           "tipo": "DESAFIO",
          //           "duracao": 0,
          //           "roletaBloco": null,
          //           "complementos": null
          //         })),
          //   ),
          // ),
          // const SizedBox(
          //   height: 21,
          // ),
          // Center(
          //   child: SizedBox(
          //     height: 400,
          //     width: 300,
          //     child: SuiteBaralhos.cardsBaralho4(
          //         executor: 'TESTE',
          //         receptor: 'TESTE 2',
          //         teste: 1,
          //         model: SentencasModel.fromMap({
          //           "id": 407,
          //           "categoria": "Faz ou Bebe (Casais)",
          //           "descricao":
          //               "Deu Sorte! Faça a pergunta que quiser ou seu parceiro(a) bebe.",
          //           "tipo": "DESAFIO",
          //           "duracao": 0,
          //           "roletaBloco": null,
          //           "complementos": null
          //         })),
          //   ),
          // ),
          // const SizedBox(
          //   height: 21,
          // ),
          // Center(
          //   child: SizedBox(
          //     height: 400,
          //     width: 300,
          //     child: SuiteBaralhos.cardsBaralho5(
          //         executor: 'TESTE',
          //         receptor: 'TESTE 2',
          //         teste: 1,
          //         model: SentencasModel.fromMap({
          //           "id": 407,
          //           "categoria": "Faz ou Bebe (Casais)",
          //           "descricao":
          //               "Deu Sorte! Faça a pergunta que quiser ou seu parceiro(a) bebe.",
          //           "tipo": "DESAFIO",
          //           "duracao": 0,
          //           "roletaBloco": null,
          //           "complementos": null
          //         })),
          //   ),
          // ),
          // const SizedBox(
          //   height: 21,
          // ),
          // Center(
          //   child: SizedBox(
          //     height: 400,
          //     width: 300,
          //     child: SuiteBaralhos.cardsBaralho6(
          //         executor: 'TESTE',
          //         receptor: 'TESTE 2',
          //         teste: 1,
          //         model: SentencasModel.fromMap({
          //           "id": 407,
          //           "categoria": "Faz ou Bebe (Casais)",
          //           "descricao":
          //               "Deu Sorte! Faça a pergunta que quiser ou seu parceiro(a) bebe.",
          //           "tipo": "DESAFIO",
          //           "duracao": 0,
          //           "roletaBloco": null,
          //           "complementos": null
          //         })),
          //   ),
          // ),
          // const SizedBox(
          //   height: 100,
          // ),
        ],
      ),
    );
  }
}
