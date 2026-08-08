class UserModel {
  final String name;
  final String username;
  final String email;
  final String password;
  final String phone;
  final String department;
  final String semester;
  final String studentId;

  const UserModel({
    required this.name,
    required this.username,
    required this.email,
    required this.password,
    required this.phone,
    required this.department,
    required this.semester,
    required this.studentId,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "username": username,
      "email": email,
      "password": password,
      "phone": phone,
      "department": department,
      "semester": semester,
      "studentId": studentId,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json["name"] ?? "",
      username: json["username"] ?? "",
      email: json["email"] ?? "",
      password: json["password"] ?? "",
      phone: json["phone"] ?? "",
      department: json["department"] ?? "",
      semester: json["semester"] ?? "",
      studentId: json["studentId"] ?? "",
    );
  }

  UserModel copyWith({
    String? name,
    String? username,
    String? email,
    String? password,
    String? phone,
    String? department,
    String? semester,
    String? studentId,
  }) {
    return UserModel(
      name: name ?? this.name,
      username: username ?? this.username,
      email: email ?? this.email,
      password: password ?? this.password,
      phone: phone ?? this.phone,
      department: department ?? this.department,
      semester: semester ?? this.semester,
      studentId: studentId ?? this.studentId,
    );
  }
}
