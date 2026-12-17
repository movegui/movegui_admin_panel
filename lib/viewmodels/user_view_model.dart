class UserViewModel {
  final String firstname;
  final String lastname;

  UserViewModel._({required this.firstname, required this.lastname});
  String get name => '$firstname $lastname';

  factory UserViewModel({
    required String firstname,
    required String lastname,
  }) => UserViewModel._(firstname: firstname, lastname: lastname);

  factory UserViewModel.fromJson(Map<String, dynamic> json) => UserViewModel._(
    firstname: json['firstname'] ?? 'Amadou',
    lastname: json['lastname'] ?? 'Dieng',
  );
}
