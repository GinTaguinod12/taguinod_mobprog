import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taguinod_mobprog/widgets/custom_text.dart';

class CustomButton extends StatefulWidget{
  CustomButton({super.key,
  
  this.buttonType = 'outlined',
  required this.buttonName,
  this.fontColor = Colors.black,
  this.outlinedColor = Colors.black,
  required this.onPressed,
  });

  final String buttonType, buttonName;
  final Color fontColor, outlinedColor;
  final Function() onPressed;


  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    if (widget.buttonType == 'outlined') {
      return OutlinedButton(onPressed: widget.onPressed,
      style: OutlinedButton.styleFrom(padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(10),
      horizontal: ScreenUtil().setWidth(30)
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      side: BorderSide(color: widget.outlinedColor),
      ),

      child: CustomText(
        text: widget.buttonName,
        fontSize: 12.sp,
        color: widget.fontColor,
      ),
      );
    } else {
      return ElevatedButton(
        onPressed: widget.onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            vertical: ScreenUtil().setHeight(10),
            horizontal: ScreenUtil().setWidth(30),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),

        child: CustomText(
          text: widget.buttonName,
          fontSize: 12.sp,
          color: widget.fontColor,
        ),
      );
    }
  }
}
