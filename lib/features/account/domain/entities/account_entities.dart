import 'package:equatable/equatable.dart';

/// Account dashboard overview returned by `GET member/dashboard`.
class AccountDashboard extends Equatable {
  const AccountDashboard({
    this.memberName = '',
    this.memberEmail = '',
    this.memberPhoto = '',
    this.remainingInterest = '',
    this.remainingContactView = '',
    this.remainingPhotoGallery = '',
    this.remainingProfileImageView = '',
    this.remainingGalleryImageView = '',
    this.packageId = 0,
    this.packageName = '',
    this.packageExpiry = '',
    this.deactivated = false,
  });

  final String memberName;
  final String memberEmail;
  final String memberPhoto;
  final String remainingInterest;
  final String remainingContactView;
  final String remainingPhotoGallery;
  final String remainingProfileImageView;
  final String remainingGalleryImageView;
  final int packageId;
  final String packageName;
  final String packageExpiry;
  final bool deactivated;

  @override
  List<Object?> get props => [
    memberName,
    memberEmail,
    memberPhoto,
    remainingInterest,
    remainingContactView,
    remainingPhotoGallery,
    remainingProfileImageView,
    remainingGalleryImageView,
    packageId,
    packageName,
    packageExpiry,
    deactivated,
  ];
}

/// Package plan returned by `GET packages`.
class MembershipPackage extends Equatable {
  const MembershipPackage({
    required this.id,
    this.name = '',
    this.image = '',
    this.expressInterest = 0,
    this.photoGallery = 0,
    this.contact = 0,
    this.profileImageView = 0,
    this.galleryImageView = 0,
    this.autoProfileMatch = 0,
    this.price = 0,
    this.priceText = '',
    this.validity = 0,
  });

  final int id;
  final String name;
  final String image;
  final int expressInterest;
  final int photoGallery;
  final int contact;
  final int profileImageView;
  final int galleryImageView;
  final int autoProfileMatch;
  final int price;
  final String priceText;
  final int validity;

  @override
  List<Object?> get props => [
    id,
    name,
    image,
    expressInterest,
    photoGallery,
    contact,
    profileImageView,
    galleryImageView,
    autoProfileMatch,
    price,
    priceText,
    validity,
  ];
}

/// Purchase invoice record returned by `GET member/package-purchase-history`.
class PackageInvoice extends Equatable {
  const PackageInvoice({
    required this.id,
    this.paymentCode = '',
    this.packageName = '',
    this.paymentMethod = '',
    this.amount = '',
    this.paymentStatus = '',
    this.date = '',
  });

  final int id;
  final String paymentCode;
  final String packageName;
  final String paymentMethod;
  final String amount;
  final String paymentStatus;
  final String date;

  bool get isPaid => paymentStatus.toLowerCase().trim() == 'paid';

  @override
  List<Object?> get props => [
    id,
    paymentCode,
    packageName,
    paymentMethod,
    amount,
    paymentStatus,
    date,
  ];
}

/// Payment method option returned by `GET payment-types`.
class PaymentOption extends Equatable {
  const PaymentOption({
    this.paymentType = '',
    this.paymentTypeKey = '',
    this.image = '',
    this.name = '',
    this.title = '',
    this.manualPaymentId,
    this.details = '',
  });

  final String paymentType;
  final String paymentTypeKey;
  final String image;
  final String name;
  final String title;
  final int? manualPaymentId;
  final String details;

  bool get isManual => paymentType.toLowerCase().trim() == 'manual_payment';

  String get displayTitle =>
      title.trim().isNotEmpty ? title.trim() : name.trim();

  @override
  List<Object?> get props => [
    paymentType,
    paymentTypeKey,
    image,
    name,
    title,
    manualPaymentId,
    details,
  ];
}

/// Legal/static page content returned by `GET static-page`.
class StaticPageContent extends Equatable {
  const StaticPageContent({required this.title, required this.content});

  final String title;
  final String content;

  @override
  List<Object?> get props => [title, content];
}
