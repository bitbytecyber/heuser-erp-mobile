import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/widgets.dart' show IconData;

/// Curated icon set, drawn from CupertinoIcons (an SF Symbols subset) so the
/// glyphs share the iOS weight and corner language. Outline glyphs are the
/// default; `*Fill` variants mark a selected tab, as on iOS. App code imports
/// `HIcons`, never `CupertinoIcons`/`Icons`, so the icon font stays a
/// one-file change.
abstract final class HIcons {
  // navigation
  /// Home / applications.
  static const IconData home = CupertinoIcons.house;

  /// Home, selected.
  static const IconData homeFill = CupertinoIcons.house_fill;

  /// Notifications bell.
  static const IconData bell = CupertinoIcons.bell;

  /// Notifications bell, selected.
  static const IconData bellFill = CupertinoIcons.bell_fill;

  /// Profile.
  static const IconData person = CupertinoIcons.person_crop_circle;

  /// Profile, selected.
  static const IconData personFill = CupertinoIcons.person_crop_circle_fill;

  /// Back chevron.
  static const IconData back = CupertinoIcons.chevron_back;

  /// Forward chevron.
  static const IconData chevronRight = CupertinoIcons.chevron_forward;

  /// Expand.
  static const IconData chevronDown = CupertinoIcons.chevron_down;

  /// Close.
  static const IconData close = CupertinoIcons.xmark;

  /// More / overflow.
  static const IconData more = CupertinoIcons.ellipsis;

  /// Settings.
  static const IconData settings = CupertinoIcons.gear_alt;

  /// Search.
  static const IconData search = CupertinoIcons.search;

  /// Filter.
  static const IconData filter = CupertinoIcons.slider_horizontal_3;

  // status
  /// Done.
  static const IconData check = CupertinoIcons.checkmark;

  /// Done (filled circle).
  static const IconData checkCircle = CupertinoIcons.checkmark_circle_fill;

  /// Pending.
  static const IconData clock = CupertinoIcons.clock;

  /// Attention.
  static const IconData warning = CupertinoIcons.exclamationmark_triangle_fill;

  /// Error.
  static const IconData error = CupertinoIcons.exclamationmark_circle_fill;

  /// Info.
  static const IconData info = CupertinoIcons.info_circle_fill;

  /// Locked.
  static const IconData lock = CupertinoIcons.lock_fill;

  /// Help.
  static const IconData help = CupertinoIcons.question_circle;

  /// Hourglass.
  static const IconData hourglass = CupertinoIcons.hourglass;

  // actions
  /// Add.
  static const IconData add = CupertinoIcons.plus;

  /// Edit.
  static const IconData edit = CupertinoIcons.pencil;

  /// Delete.
  static const IconData delete = CupertinoIcons.trash;

  /// Delete the last character (a keypad's backspace).
  static const IconData backspace = CupertinoIcons.delete_left;

  /// Upload.
  static const IconData upload = CupertinoIcons.arrow_up_doc;

  /// Download.
  static const IconData download = CupertinoIcons.tray_arrow_down;

  /// Share.
  static const IconData share = CupertinoIcons.square_arrow_up;

  /// Copy.
  static const IconData copy = CupertinoIcons.doc_on_doc;

  /// Refresh.
  static const IconData refresh = CupertinoIcons.arrow_clockwise;

  /// Send.
  static const IconData send = CupertinoIcons.paperplane_fill;

  /// Logout.
  static const IconData logout = CupertinoIcons.square_arrow_right;

  /// Visibility on.
  static const IconData eye = CupertinoIcons.eye;

  /// Visibility off.
  static const IconData eyeOff = CupertinoIcons.eye_slash;

  /// Camera.
  static const IconData camera = CupertinoIcons.camera_fill;

  /// Gallery.
  static const IconData gallery = CupertinoIcons.photo_on_rectangle;

  /// File / document.
  static const IconData file = CupertinoIcons.doc_text;

  /// PDF.
  static const IconData pdf = CupertinoIcons.doc_richtext;

  /// Attachment.
  static const IconData attach = CupertinoIcons.paperclip;

  // domain
  /// Calendar / interview.
  static const IconData calendar = CupertinoIcons.calendar;

  /// Sports trial.
  static const IconData sports = CupertinoIcons.sportscourt;

  /// Offer / letter.
  static const IconData offer = CupertinoIcons.rosette;

  /// Payment.
  static const IconData payment = CupertinoIcons.creditcard;

  /// School.
  static const IconData school = CupertinoIcons.building_2_fill;

  /// Family.
  static const IconData family = CupertinoIcons.person_2_fill;

  /// Library (books on a shelf).
  static const IconData library = CupertinoIcons.book_circle;

  /// A discipline record (a flag).
  static const IconData conduct = CupertinoIcons.flag;

  /// A single photo.
  static const IconData photo = CupertinoIcons.photo;

  /// Subjects / studies.
  static const IconData studies = CupertinoIcons.book;

  /// Statement / review.
  static const IconData review = CupertinoIcons.checkmark_seal;

  /// Email.
  static const IconData mail = CupertinoIcons.envelope_fill;

  /// Phone.
  static const IconData phone = CupertinoIcons.phone_fill;

  /// Location.
  static const IconData location = CupertinoIcons.location_solid;

  /// Palette / appearance.
  static const IconData palette = CupertinoIcons.paintbrush_fill;

  /// Dark mode.
  static const IconData darkMode = CupertinoIcons.moon_fill;

  /// Light mode.
  static const IconData lightMode = CupertinoIcons.sun_max_fill;

  /// Fingerprint.
  static const IconData fingerprint = CupertinoIcons.lock_shield_fill;

  /// Offline.
  static const IconData offline = CupertinoIcons.wifi_slash;

  /// Timeline dot.
  static const IconData dot = CupertinoIcons.circle_fill;

  /// Shield / security.
  static const IconData shield = CupertinoIcons.shield_fill;

  /// Sparkle / new.
  static const IconData sparkle = CupertinoIcons.sparkles;

  /// A phone or tablet (a signed-in device).
  static const IconData devicePhone = CupertinoIcons.device_phone_portrait;

  /// A computer (a signed-in browser).
  static const IconData deviceComputer = CupertinoIcons.device_desktop;
}
