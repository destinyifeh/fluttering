class User {
  final String? name;
  final String? photo;
  User({this.name, this.photo});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name']['first'],
      photo: json['picture']['thumbnail'],
    );
  }

  @override
  String toString() {
    return 'User(name: $name, photo: $photo)';
  }
}
