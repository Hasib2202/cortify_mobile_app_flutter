class UserModel {
  final String id;
  final String email;
  final String fullName;
  final String subscriptionTier;

  const UserModel({
    required this.id,
    required this.email,
    required this.fullName,
    required this.subscriptionTier,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      fullName: json['fullName'] as String? ?? '',
      subscriptionTier: json['subscriptionTier'] as String? ?? 'free',
    );
  }
}
