import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskati/Core/constants/app_assets.dart';
import 'package:taskati/Core/stayels/app_colors.dart';
import 'package:taskati/Core/stayels/text_styles.dart';
import 'package:taskati/Core/widgets/custom_form_field.dart';
import 'package:taskati/Core/widgets/main_custom_button.dart';
import 'package:taskati/Core/widgets/secondry_button.dart';

class CompleteProfile extends StatefulWidget {
  const CompleteProfile({super.key});

  @override
  State<CompleteProfile> createState() => _CompleteProfileState();
}

class _CompleteProfileState extends State<CompleteProfile> {
  String? path;
  final namecontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Complete Your Profile', style: TextStyles.title),
              SizedBox(height: 86),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Profile Image',
                  style: TextStyles.body2.copyWith(color: AppColor.gray),
                ),
              ),
              SizedBox(height: 21),
              Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(
                    radius: 82,
                    backgroundImage: path == null
                        ? AssetImage(AppAssets.user)
                        : FileImage(File(path!)),
                  ),
                  if (path != null)
                    Positioned(
                      right: 5,
                      bottom: 5,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            path = null;
                          });
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.delete, color: AppColor.error),
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 34),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SecondryButton(
                    text: 'From Camera',
                    onpress: () async {
                      var image = await ImagePicker().pickImage(
                        source: ImageSource.camera,
                      );
                      if (image != null) {
                        setState(() {
                          path = image.path;
                        });
                      }
                    },
                  ),
                  SizedBox(width: 12),
                  SecondryButton(
                    text: 'From Gallery',
                    onpress: () async {
                      var image = await ImagePicker().pickImage(
                        source: ImageSource.gallery,
                      );
                      if (image != null) {
                        setState(() {
                          path = image.path;
                        });
                      }
                    },
                  ),
                ],
              ),
              SizedBox(height: 45),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Your Name',
                  style: TextStyles.body2.copyWith(color: AppColor.gray),
                ),
              ),
              SizedBox(height: 8),
              CustomFormField(texthint: 'name', controller: namecontroller),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(22.0),
        child: SizedBox(
          height: 48,
          width: 331,
          child: MainCustomButton(
            redius: 14,
            text: 'Let’s Start !',
            onpress: () {
              if (namecontroller.text.isNotEmpty && path != null) {
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('image & name can not be empty')),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
