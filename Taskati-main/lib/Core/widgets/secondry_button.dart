import 'package:flutter/material.dart';
import 'package:taskati/Core/stayels/app_colors.dart';
import 'package:taskati/Core/stayels/text_styles.dart';

class SecondryButton extends StatelessWidget {
  const SecondryButton({
    super.key,
    this.radius = 9,
    required this.text,
    this.onpress,
  });
  final String text;
  final double radius;
  final Function? onpress;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 9, horizontal: 15),
        backgroundColor: AppColor.buttonbackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(radius),
        ),
      ),
      onPressed: () {
        onpress?.call();
      },
      child: Text(
        text,
        style: TextStyles.subtitle.copyWith(color: AppColor.primary),
      ),
    );
  }
}
