class UserModel {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final String? bloodGroup;
  final int? age;
  final String? emergencyContact;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    this.bloodGroup,
    this.age,
    this.emergencyContact,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    String? bloodGroup,
    int? age,
    String? emergencyContact,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      age: age ?? this.age,
      emergencyContact: emergencyContact ?? this.emergencyContact,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatarUrl': avatarUrl,
      'bloodGroup': bloodGroup,
      'age': age,
      'emergencyContact': emergencyContact,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      avatarUrl: json['avatarUrl'] as String?,
      bloodGroup: json['bloodGroup'] as String?,
      age: json['age'] as int?,
      emergencyContact: json['emergencyContact'] as String?,
    );
  }
}
