import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:otib_pesquisas/constants/colors/colors_constants.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class CustomShadTextFormFieldInput extends StatelessWidget {
  final TextEditingController controller;
  final Color cursorColor;
  final Color buttonBackGroundColor;
  final Color borderColor;
  final String placeholder;
  final Function? validator;
  final MaskTextInputFormatter? mask;
  const CustomShadTextFormFieldInput({
    super.key,
    required this.controller,
    required this.cursorColor,
    required this.buttonBackGroundColor,
    required this.borderColor,
    required this.placeholder, this.validator, this.mask,
  });

  @override
  Widget build(BuildContext context) {
    return ShadInputFormField(
      controller: controller,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly, if(mask!=null)mask!],
      keyboardType: TextInputType.numberWithOptions(),
      validator: (value) {
        if (value.isEmpty) {
          return "Por favor insira um valor!";
        }
        validator;
        return null;
      },
      padding: EdgeInsets.all(12.h),
      cursorColor: cursorColor,
      decoration: ShadDecoration(
        color: buttonBackGroundColor,
        border: ShadBorder.all(color: borderColor, strokeAlign: 0.5),
        secondaryFocusedBorder: ShadBorder.none,
      ),

      placeholder: Text(
        placeholder,
        style: TextStyle(
          color: ColorsConstants().MUTED_FOREGROUND,
          fontSize: 16.sp,
        ),
      ),
    );
  }
}
