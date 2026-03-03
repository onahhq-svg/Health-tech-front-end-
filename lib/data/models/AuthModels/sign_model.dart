class AuthModel {
  String fullName;
  String mail;
  String id;
  bool? agreeToTerm;
  String token;

  AuthModel({
    required this.fullName,
    required this.mail,
    required this.id,
    required this.token,
    this.agreeToTerm,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      fullName: json['fullName'],
      mail: json['mail'],
      id: json['id'],
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson(AuthModel card){
    return{
      'fullName': card.fullName,
      'mail': card.mail,
      'id': card.id,
      'token': card.token
    };
  }
}
