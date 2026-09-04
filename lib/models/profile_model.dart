import 'package:authapp/core/api/endpoints.dart';

class ProfileModel {
  final String firstName;
  final String lastName;
  final String email;
  final String image;

  ProfileModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.image,
  });
  factory ProfileModel.formjson(json) {
    return ProfileModel(
      firstName: json[ApiKey.firstName],
      lastName: json[ApiKey.lastName],
      email: json[ApiKey.email],
      image: json['image'],
    );
  }
}
