import 'package:wesall_app/models_response/manage_profile/get_manage_profile/family_get_response.dart';
import 'package:flutter/material.dart';

class FamilyState {
  bool? isloading;
  bool? pageloader;
  FamilyGetResponse? familyGetResponse;
  TextEditingController? fatherController = TextEditingController();
  TextEditingController? fatherOccupationController = TextEditingController();
  TextEditingController? motherController = TextEditingController();
  TextEditingController? motherOccupationController = TextEditingController();
  TextEditingController? siblingController = TextEditingController();
  TextEditingController? noOfBrothersController = TextEditingController();
  TextEditingController? noOfSistersController = TextEditingController();
  TextEditingController? aboutParentsController = TextEditingController();
  TextEditingController? aboutSiblingsController = TextEditingController();
  TextEditingController? aboutRelativesController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  FamilyData? familyData;

  FamilyState({
    this.isloading,
    this.pageloader,
    this.familyGetResponse,
    this.fatherController,
    this.fatherOccupationController,
    this.motherController,
    this.motherOccupationController,
    this.siblingController,
    this.noOfBrothersController,
    this.noOfSistersController,
    this.aboutParentsController,
    this.aboutSiblingsController,
    this.aboutRelativesController,
    this.familyData,
  });

  FamilyState.initialState()
      : isloading = false,
        familyData = null,
        fatherController = TextEditingController(text: ''),
        fatherOccupationController = TextEditingController(text: ''),
        motherController = TextEditingController(text: ''),
        motherOccupationController = TextEditingController(text: ''),
        siblingController = TextEditingController(text: ''),
        noOfBrothersController = TextEditingController(text: ''),
        noOfSistersController = TextEditingController(text: ''),
        aboutParentsController = TextEditingController(text: ''),
        aboutSiblingsController = TextEditingController(text: ''),
        aboutRelativesController = TextEditingController(text: ''),
        pageloader = false;
}
