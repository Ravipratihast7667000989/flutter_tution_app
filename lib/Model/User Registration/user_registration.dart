// import 'dart:io';
// //
// // class UserRegistration {
// //   String? sId;
// //   String? firstname;
// //   String? lastname;
// //   String? phoneNumber;
// //   String? email;
// //   String? password;
// //   String? image;
// //   String? createdAt;
// //   String? updatedAt;
// //   int? iV;
// //
// //   UserRegistration({
// //     required this.firstname,
// //     required this.lastname,
// //     required this.phoneNumber,
// //     required this.email,
// //     required this.password,
// //     required this.image,
// //   });
// //
// //   Map<String, String> toJson() {
// //     return {
// //       'firstname': ?firstname,
// //       'lastname': ?lastname,
// //       'phoneNumber': ?phoneNumber,
// //       'email': ?email,
// //       'password': ?password,
// //       'image': ?image,
// //     };
// //   }
// // }
//
//
//
// class UserRegistration {
//   String? firstname;
//   String? lastname;
//   String? phoneNumber;
//   String? email;
//   String? password;
//   File? profileImage;
//
//
//   UserRegistration({
//     required this.firstname,
//     required this.lastname,
//     required this.phoneNumber,
//     required this.email,
//     required this.password,
//     this.profileImage});
// }
//
//

import 'dart:io';

class UserRegistration {
  String? firstname;
  String? lastname;
  String? phoneNumber;
  String? email;
  String? password;
  String? studentId;
  File? profileImage;

  UserRegistration({
    required this.firstname,
    required this.email,
    required this.profileImage,
    required image,
    required lastname,
    required phoneNumber,
    required password,
    required studentId
  });

  factory UserRegistration.fromJson(Map<String, dynamic> json) {
    return UserRegistration(
      firstname: json['firstname'],
      lastname: json['lastname'],
      phoneNumber: json['phoneNumber'],
      email: json['email'],
      password: json['password'],
      studentId: json['studentId'],
      image: json['image'],
      profileImage: json['image'],
    );
  }
}
