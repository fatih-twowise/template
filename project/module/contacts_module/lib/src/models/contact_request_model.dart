final class ContactRequestModel {
  final String name;
  final String email;
  final String subject;
  final String message;

  const ContactRequestModel({
    required this.name,
    required this.email,
    required this.subject,
    required this.message,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'subject': subject,
      'message': message,
    };
  }

  factory ContactRequestModel.fromJson(Map<String, dynamic> json) {
    return ContactRequestModel(
      name: json['name'] as String,
      email: json['email'] as String,
      subject: json['subject'] as String,
      message: json['message'] as String,
    );
  }

  @override
  String toString() {
    return 'name: $name, email: $email, subject: $subject, message: $message';
  }
}

