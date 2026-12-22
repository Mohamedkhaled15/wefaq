import 'package:equatable/equatable.dart';

/// An interest request (received) or sent interest from the backend.
class InterestMember extends Equatable {
  const InterestMember({
    this.interestId = 0,
    required this.userId,
    this.name = '',
    this.photo = '',
    this.age = 0,
    this.country = '',
    this.religion = '',
    this.motherTongue = '',
    this.status = '',
    this.packageUpdateAlert = false,
  });

  /// Identifier of the interest record (used by accept / reject).
  final int interestId;
  final int userId;
  final String name;
  final String photo;
  final int age;
  final String country;
  final String religion;
  final String motherTongue;
  final String status;
  final bool packageUpdateAlert;

  bool get hasPhoto => photo.trim().isNotEmpty;

  @override
  List<Object?> get props => [
    interestId,
    userId,
    name,
    photo,
    age,
    country,
    religion,
    motherTongue,
    status,
    packageUpdateAlert,
  ];
}
