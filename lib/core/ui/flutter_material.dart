// Central Material import for the app.
//
// Flutter 3.50 deprecates `package:flutter/material.dart` in favour of
// `package:material_ui/material_ui.dart`, but several plugins this app depends
// on (intl_phone_number_input, multiselect, …) still use the SDK Material
// types. Mixing both libraries creates two incompatible sets of widgets
// (two `InputDecoration`, `SnackBar`, … types), so the whole app must use one
// namespace. Import this barrel instead of `package:flutter/material.dart`;
// when the plugin ecosystem is ready the migration is a one-line change here.
// ignore_for_file: deprecated_member_use
export 'package:flutter/material.dart';
