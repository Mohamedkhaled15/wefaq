import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/models_response/common_models/ddown.dart';
import 'package:wesall_app/models_response/manage_profile/get_manage_profile/basic_Info_get_response.dart';

class BasicInfoState {
  BasicInfoData? basicInfo;
  TextEditingController? f_nameController = TextEditingController();
  TextEditingController? l_nameController = TextEditingController();
  TextEditingController? no_childController = TextEditingController();
  TextEditingController? mahrAmountController = TextEditingController();

  TextEditingController? phoneController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  GlobalKey<FormState> get formKey => _formKey;

  //for image uploading
  ImagePicker picker = ImagePicker();
  File? image;
  String? imageName;
  //for image uploading end

  List<String> gender_items = ['Male', 'Female'];
  bool? isloading;
  DDown? marital_status_value;
  DDown? on_behalves_value;
  String? gendervalue = "Male";

  DateTime date;

  BasicInfoState({
    this.basicInfo,
    this.isloading,
    this.f_nameController,
    this.l_nameController,
    this.no_childController,
    this.mahrAmountController,
    this.phoneController,
    required this.date,
  });

  BasicInfoState.initialState()
    : isloading = false,
      f_nameController = TextEditingController(text: ''),
      l_nameController = TextEditingController(text: ''),
      no_childController = TextEditingController(text: ''),
      mahrAmountController = TextEditingController(text: ''),
      phoneController = TextEditingController(text: ''),
      date = DateTime.now();
}
