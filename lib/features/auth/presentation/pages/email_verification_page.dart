import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:keyvo/core/constants/icons.dart';
import 'package:keyvo/core/themes/app_text_styles.dart';
import 'package:keyvo/core/widgets/buttons/app_buttons.dart.dart';
import 'package:keyvo/core/widgets/inputs/input_field.dart';

class EmailVerificationPage extends StatefulWidget {
  const EmailVerificationPage({super.key});

  @override
  State<EmailVerificationPage> createState() => _EmailVerificationPageState();
}

class _EmailVerificationPageState extends State<EmailVerificationPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _codeController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: SvgPicture.asset(Kicons.logoBlack, width: 110.w),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 20.w, top: 20.h, right: 20.w),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //--TITLE--
                  Text("Email Verification", style: KtextStyles.h2),
                  SizedBox(height: 10.h),
                  Text(
                    "Enter the code sent to your email",
                    style: KtextStyles.bodyRegular,
                  ),
                  SizedBox(height: 30.h),
                  //--CODE field--
                  InputField(
                    validator: Validator.otpValidator,
                    controller: _codeController,
                    inputType: TextInputType.visiblePassword,
                    isPassword: false,
                    label: "",
                  ),
                  SizedBox(height: 30.h),

                  //--SUBMIT--
                  AppButtons.primary(
                    label: "SUBMIT",
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // TODO:verify email
                        context.push("/login");
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
