import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/account_entities.dart';

class AccountDashboardModel extends AccountDashboard {
  const AccountDashboardModel({
    super.memberName,
    super.memberEmail,
    super.memberPhoto,
    super.remainingInterest,
    super.remainingContactView,
    super.remainingPhotoGallery,
    super.remainingProfileImageView,
    super.remainingGalleryImageView,
    super.packageId,
    super.packageName,
    super.packageExpiry,
    super.deactivated,
  });

  factory AccountDashboardModel.fromJson(Map<String, dynamic> json) {
    final pkg =
        json.getMap(['current_package_info']) ?? const <String, dynamic>{};

    return AccountDashboardModel(
      memberName: json.getString(['member_name']),
      memberEmail: json.getString(['member_email']),
      memberPhoto: json.getString(['member_photo']),
      remainingInterest: _stringify(json['remaining_interest']),
      remainingContactView: _stringify(json['remaining_contact_view']),
      remainingPhotoGallery: _stringify(json['remaining_photo_gallery']),
      remainingProfileImageView: _stringify(
        json['remaining_profile_image_view'],
      ),
      remainingGalleryImageView: _stringify(
        json['remaining_gallery_image_view'],
      ),
      packageId: pkg.getInt(['package_id']),
      packageName: pkg.getString(['package_name']),
      packageExpiry: pkg.getString(['package_expiry']),
      deactivated: json.getBool(['deactivated']),
    );
  }

  static String _stringify(dynamic value) {
    if (value == null) return '';
    return '$value'.trim();
  }

  AccountDashboard toEntity() => AccountDashboard(
    memberName: memberName,
    memberEmail: memberEmail,
    memberPhoto: memberPhoto,
    remainingInterest: remainingInterest,
    remainingContactView: remainingContactView,
    remainingPhotoGallery: remainingPhotoGallery,
    remainingProfileImageView: remainingProfileImageView,
    remainingGalleryImageView: remainingGalleryImageView,
    packageId: packageId,
    packageName: packageName,
    packageExpiry: packageExpiry,
    deactivated: deactivated,
  );
}

class MembershipPackageModel extends MembershipPackage {
  const MembershipPackageModel({
    required super.id,
    super.name,
    super.image,
    super.expressInterest,
    super.photoGallery,
    super.contact,
    super.profileImageView,
    super.galleryImageView,
    super.autoProfileMatch,
    super.price,
    super.priceText,
    super.validity,
  });

  factory MembershipPackageModel.fromJson(Map<String, dynamic> json) {
    return MembershipPackageModel(
      id: json.getInt(['package_id', 'id']),
      name: json.getString(['name']),
      image: json.getString(['image']),
      expressInterest: json.getInt(['express_interest']),
      photoGallery: json.getInt(['photo_gallery']),
      contact: json.getInt(['contact']),
      profileImageView: json.getInt(['profile_image_view']),
      galleryImageView: json.getInt(['gallery_image_view']),
      autoProfileMatch: json.getInt(['auto_profile_match']),
      price: json.getInt(['price']),
      priceText: json.getString(['price_text', 'priceText']),
      validity: json.getInt(['validity']),
    );
  }

  MembershipPackage toEntity() => MembershipPackage(
    id: id,
    name: name,
    image: image,
    expressInterest: expressInterest,
    photoGallery: photoGallery,
    contact: contact,
    profileImageView: profileImageView,
    galleryImageView: galleryImageView,
    autoProfileMatch: autoProfileMatch,
    price: price,
    priceText: priceText,
    validity: validity,
  );
}

class PackageInvoiceModel extends PackageInvoice {
  const PackageInvoiceModel({
    required super.id,
    super.paymentCode,
    super.packageName,
    super.paymentMethod,
    super.amount,
    super.paymentStatus,
    super.date,
  });

  factory PackageInvoiceModel.fromJson(Map<String, dynamic> json) {
    return PackageInvoiceModel(
      id: json.getInt(['package_payment_id', 'id']),
      paymentCode: json.getString(['payment_code']),
      packageName: json.getString(['package_name']),
      paymentMethod: json.getString(['payment_method']),
      amount: json.getString(['amount']),
      paymentStatus: json.getString(['payment_status']),
      date: json.getString(['date']),
    );
  }

  PackageInvoice toEntity() => PackageInvoice(
    id: id,
    paymentCode: paymentCode,
    packageName: packageName,
    paymentMethod: paymentMethod,
    amount: amount,
    paymentStatus: paymentStatus,
    date: date,
  );
}

class PaymentOptionModel extends PaymentOption {
  const PaymentOptionModel({
    super.paymentType,
    super.paymentTypeKey,
    super.image,
    super.name,
    super.title,
    super.manualPaymentId,
    super.details,
  });

  factory PaymentOptionModel.fromJson(Map<String, dynamic> json) {
    final rawManualId = json['manual_payment_id'];
    return PaymentOptionModel(
      paymentType: json.getString(['payment_type']),
      paymentTypeKey: json.getString(['payment_type_key']),
      image: json.getString(['image']),
      name: json.getString(['name']),
      title: json.getString(['title']),
      manualPaymentId:
          rawManualId is num
              ? rawManualId.toInt()
              : int.tryParse('${rawManualId ?? ''}'.trim()),
      details: json.getString(['details']),
    );
  }

  PaymentOption toEntity() => PaymentOption(
    paymentType: paymentType,
    paymentTypeKey: paymentTypeKey,
    image: image,
    name: name,
    title: title,
    manualPaymentId: manualPaymentId,
    details: details,
  );
}

class StaticPageContentModel extends StaticPageContent {
  const StaticPageContentModel({
    required super.title,
    required super.content,
  });

  factory StaticPageContentModel.fromJson(Map<String, dynamic> json) {
    return StaticPageContentModel(
      title: json.getString(['title']),
      content: json.getString(['content']),
    );
  }

  StaticPageContent toEntity() =>
      StaticPageContent(title: title, content: content);
}
