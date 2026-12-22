import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/interest_member.dart';

class InterestMemberModel extends InterestMember {
  const InterestMemberModel({
    super.interestId,
    required super.userId,
    super.name,
    super.photo,
    super.age,
    super.country,
    super.religion,
    super.motherTongue,
    super.status,
    super.packageUpdateAlert,
  });

  factory InterestMemberModel.fromJson(Map<String, dynamic> json) {
    return InterestMemberModel(
      interestId: json.getInt(['id']),
      userId: json.getInt(['user_id', 'userId', 'id']),
      name: json.getString(['name']),
      photo: json.getString(['photo']),
      age: json.getInt(['age']),
      country: json.getString(['country']),
      religion: json.getString(['religion']),
      motherTongue: json.getString(['mothere_tongue', 'mother_tongue']),
      status: json.getString(['status']),
      packageUpdateAlert: json.getBool(['package_update_alert']),
    );
  }

  InterestMember toEntity() => InterestMember(
    interestId: interestId,
    userId: userId,
    name: name,
    photo: photo,
    age: age,
    country: country,
    religion: religion,
    motherTongue: motherTongue,
    status: status,
    packageUpdateAlert: packageUpdateAlert,
  );
}
