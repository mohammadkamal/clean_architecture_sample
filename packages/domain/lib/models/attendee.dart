/// Attendee model representing an attendee entity
class Attendee {
  final String id;
  final String name;
  final String email;
  final String? phoneNumber;
  final DateTime registrationDate;

  const Attendee({
    required this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
    required this.registrationDate,
  });

  Attendee copyWith({
    String? id,
    String? name,
    String? email,
    String? phoneNumber,
    DateTime? registrationDate,
  }) {
    return Attendee(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      registrationDate: registrationDate ?? this.registrationDate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'registrationDate': registrationDate.toIso8601String(),
    };
  }

  factory Attendee.fromJson(Map<String, dynamic> json) {
    return Attendee(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      registrationDate: DateTime.parse(json['registrationDate'] as String),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Attendee &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          email == other.email &&
          phoneNumber == other.phoneNumber;

  @override
  int get hashCode =>
      id.hashCode ^ name.hashCode ^ email.hashCode ^ phoneNumber.hashCode;

  @override
  String toString() {
    return 'Attendee{id: $id, name: $name, email: $email, phoneNumber: $phoneNumber, registrationDate: $registrationDate}';
  }
}
