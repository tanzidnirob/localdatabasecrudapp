class Contact {
  int? id;

  String name;
  String phone;
  String email;
  String address;

  int isFavorite;

  Contact({
    this.id,

    required this.name,
    required this.phone,
    required this.email,
    required this.address,

    this.isFavorite = 0,
  });

  // Convert Contact object into Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'isFavorite': isFavorite,
    };
  }

  // Convert SQLite Map into Contact object
  factory Contact.fromMap(
      Map<String, dynamic> map,
      ) {
    return Contact(
      id: map['id'],

      name: map['name'] ?? '',

      phone: map['phone'] ?? '',

      email: map['email'] ?? '',

      address: map['address'] ?? '',

      isFavorite:
      map['isFavorite'] ?? 0,
    );
  }
}