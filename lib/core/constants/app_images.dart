/// Every bundled asset, referenced by name.
///
/// The icon set mirrors the Figma kit: the lucide glyphs exported as SVG, so
/// design and app always render the same shapes. Widgets must use these
/// constants instead of inline `'assets/...'` strings, which keeps a renamed
/// file a one-line change and makes asset usage greppable.
abstract final class AppImages {
  static const String _icons = 'assets/icons';

  // Feedback & status
  static const String alertCircle = '$_icons/alert_circle.svg';
  static const String alertTriangle = '$_icons/alert_triangle.svg';
  static const String check = '$_icons/check.svg';
  static const String circleCheck = '$_icons/circle_check.svg';
  static const String circleX = '$_icons/circle_x.svg';
  static const String helpCircle = '$_icons/help_circle.svg';
  static const String info = '$_icons/info.svg';
  static const String x = '$_icons/x.svg';

  // Navigation & chrome
  static const String arrowLeft = '$_icons/arrow_left.svg';
  static const String arrowRight = '$_icons/arrow_right.svg';
  static const String chevronDown = '$_icons/chevron_down.svg';
  static const String chevronLeft = '$_icons/chevron_left.svg';
  static const String logOut = '$_icons/log_out.svg';
  static const String search = '$_icons/search.svg';
  static const String settings = '$_icons/settings.svg';
  static const String slidersHorizontal = '$_icons/sliders_horizontal.svg';

  // People & profile
  static const String badgeCheck = '$_icons/badge_check.svg';
  static const String crown = '$_icons/crown.svg';
  static const String heart = '$_icons/heart.svg';
  static const String personStanding = '$_icons/person_standing.svg';
  static const String shieldCheck = '$_icons/shield_check.svg';
  static const String sparkles = '$_icons/sparkles.svg';
  static const String star = '$_icons/star.svg';
  static const String sun = '$_icons/sun.svg';
  static const String user = '$_icons/user.svg';
  static const String userRound = '$_icons/user_round.svg';
  static const String users = '$_icons/users.svg';
  static const String usersRound = '$_icons/users_round.svg';

  // Media & documents
  static const String camera = '$_icons/camera.svg';
  static const String creditCard = '$_icons/credit_card.svg';
  static const String eye = '$_icons/eye.svg';
  static const String eyeOff = '$_icons/eye_off.svg';
  static const String image = '$_icons/image.svg';
  static const String images = '$_icons/images.svg';

  // Education & work
  static const String graduationCap = '$_icons/graduation_cap.svg';

  // Communication
  static const String bell = '$_icons/bell.svg';
  static const String mail = '$_icons/mail.svg';
  static const String messageCircle = '$_icons/message_circle.svg';
  static const String phone = '$_icons/phone.svg';
  static const String send = '$_icons/send.svg';

  // Content & actions
  static const String bookmark = '$_icons/bookmark.svg';
  static const String calendar = '$_icons/calendar.svg';
  static const String lock = '$_icons/lock.svg';
  static const String mapPin = '$_icons/map_pin.svg';
  static const String minus = '$_icons/minus.svg';
  static const String moreHorizontal = '$_icons/more_horizontal.svg';
  static const String plus = '$_icons/plus.svg';
  static const String trash2 = '$_icons/trash_2.svg';
}
