import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:otib_pesquisas/constants/colors/colors_constants.dart';
import 'package:otib_pesquisas/constants/image_constants.dart';
import 'package:otib_pesquisas/ui/widgets/custom_shad_inputs.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final color = ColorsConstants();
    TextEditingController cpf_controller = TextEditingController();
    TextEditingController access_pin_controller = TextEditingController();
    final _formKey = GlobalKey<FormState>();
    final cpfMaskFormatter = MaskTextInputFormatter(
      mask: '###.###.###-##',
      filter: {"#": RegExp(r'[0-9]')},
    );
    return Scaffold(
      backgroundColor: ColorsConstants().BASE_BACKGROUND,
      body: SafeArea(
        child: Center(
          child: Form(
            key: _formKey,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.h),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 30.h, top: 30.h),
                      padding: EdgeInsets.symmetric(vertical: 40.h),
                      height: 320.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        color: ColorsConstants().SECONDARY_COLOR,
                      ),
                      child: Image.asset(ImageConstants().OTIB_LOGO),
                    ),
                    Text(
                      "Bem vindo ao OTIB Pesquisas",
                      style: ShadTheme.of(context).textTheme.h2,
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      "Entre para continuar",
                      style: ShadTheme.of(context).textTheme.h4,
                    ),
                    SizedBox(height: 30.h),
                    CustomShadTextFormFieldInput(
                      controller: cpf_controller,
                      cursorColor: color.PRIMARY_BUTTON_COLOR,
                      buttonBackGroundColor: color.SECONDARY_COLOR,
                      borderColor: color.PRIMARY_BORDER_COLOR,
                      placeholder: "CPF",
                      mask: cpfMaskFormatter,
                    ),
                    SizedBox(height: 15.h),

                    CustomShadTextFormFieldInput(
                      controller: access_pin_controller,
                      cursorColor: color.PRIMARY_BUTTON_COLOR,
                      buttonBackGroundColor: color.SECONDARY_COLOR,
                      borderColor: color.PRIMARY_BORDER_COLOR,
                      placeholder: "PIN de acesso",
                    ),

                    SizedBox(height: 15.h),

                    ShadButton(
                      height: 45.w,
                      backgroundColor: ColorsConstants().PRIMARY_BUTTON_COLOR,
                      leading: Text(
                        "Entrar",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();
                        }
                      },
                    ),
                    SizedBox(height: 30.h),

                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Ajuda',
                        style: ShadTheme.of(context).textTheme.table,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
