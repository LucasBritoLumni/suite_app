// ignore_for_file: public_member_api_docs, sort_constructors_first
class UserModel {
  String token;
  String? name;
  String? plan;
  String? email;
  String? expiracao;

  ///VALIDA OS 3 STATUS DO PLANO ACTIVE - EXPIRING - EXPIRED
  String? status;
  Map? plano;

  UserModel({
    required this.token,
    this.name,
    this.plan,
    this.email,
    this.expiracao,
    this.plano,
    this.status,
  });

  UserModel.fromJson(Map json)
      : token = json['token'] ?? '',
        name = json['nome'] ?? '',
        email = json['email'] ?? '',
        plano = json['plano'] {
    plan = plano?['tipo'];
    status = plano?['status'];
    expiracao = plano?['expiracao'];
  }
  //json['date']!;

  Map<String, dynamic> toMap() => {
        'token': token,
        'name': name,
        'plan': plan,
        'email': email,
        'expiracao': expiracao,
        'status': status,
        'plano': plano,
      };

  @override
  String toString() {
    return 'UserModel(token: $token, name: $name, plan: $plan, email: $email, expiracao: $expiracao, status: $status, plano: $plano)';
  }
}
