import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:keyvo/core/constants/icons.dart';
import 'package:keyvo/core/themes/app_colors.dart';
import 'package:keyvo/core/themes/app_text_styles.dart';
import 'package:keyvo/core/widgets/buttons/app_buttons.dart.dart';
import 'package:keyvo/core/widgets/inputs/input_field.dart';

class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: context.pop,
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Kcolors.textPrimary,
          ),
        ),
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
                  Text("Reset Your Password", style: KtextStyles.h2),
                  SizedBox(height: 10.h),
                  Text("Enter your email", style: KtextStyles.bodyRegular),
                  SizedBox(height: 30.h),
                  //--CODE field--
                  InputField(
                    validator: Validator.emailValidator,
                    controller: _emailController,
                    inputType: TextInputType.emailAddress,
                    isPassword: false,
                    label: "Email",
                  ),
                  SizedBox(height: 30.h),

                  //--SUBMIT--
                  AppButtons.primary(
                    label: "SUBMIT",
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // TODO: implement forget password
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
