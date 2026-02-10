class LoginModel {
  final String name;
  final String email;
  final double salary;
  final double balance;
  final String country;

  LoginModel({
    required this.name,
    required this.email,
    required this.salary,
    required this.balance,
   required this.country,
  });
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'salary': salary,
      'balance': balance,
      'country': country,
    };
  }
  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      name: json['name'],
      email: json['email'],
      salary: (json['salary'] as num).toDouble(),
      balance: (json['balance'] as num).toDouble(),
      country: json['country'],
    );
  }
}