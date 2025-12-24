import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:keyvo/core/constants/icons.dart';
import 'package:keyvo/core/constants/images.dart';
import 'package:keyvo/core/themes/app_colors.dart';
import 'package:keyvo/core/themes/app_text_styles.dart';
import 'package:keyvo/core/widgets/buttons/app_buttons.dart.dart';
import 'package:keyvo/core/widgets/inputs/input_field.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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
                  Text(
                    "Welcome Back!\nReady to hit the road?",
                    style: KtextStyles.h2,
                  ),

                  SizedBox(height: 30.h),
                  //--EMAIL--
                  InputField(
                    validator: Validator.emailValidator,
                    controller: _emailController,
                    inputType: TextInputType.emailAddress,
                    isPassword: false,
                    label: "Email",
                    suffix: Icon(
                      Icons.email_rounded,
                      color: Kcolors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 18.h),
                  //--PASSWORD--
                  InputField(
                    validator: Validator.passwordValidator,
                    controller: _passwordController,
                    inputType: TextInputType.visiblePassword,
                    isPassword: true,
                    label: "Password",
                    suffix: IconButton(
                      padding: EdgeInsets.zero,
                      icon: Icon(
                        Icons.visibility_rounded,
                        color: Kcolors.textSecondary,
                      ),

                      onPressed: () {
                        //TODO: Show Password
                      },
                    ),
                  ),
                  SizedBox(height: 18.h),

                  //--remember me - forgot password--
                  Row(
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            value: true,
                            activeColor: Kcolors.button,
                            onChanged: (value) {
                              //TODO: Remember me
                            },
                          ),
                          Text("Remember me", style: KtextStyles.subtitleSmall),
                        ],
                      ),
                      const Spacer(),

                      TextButton(
                        onPressed: () {
                          context.push('/forgetPassword');
                        },
                        child: Text(
                          "Forgot Password?",
                          style: KtextStyles.subtitleSmall.copyWith(
                            color: Kcolors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18.h),
                  //--LOGIN--
                  AppButtons.primary(
                    label: "LOGIN",
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        //TODO: LOGIN
                      }
                    },
                  ),
                  SizedBox(height: 18.h),
                  //--SIGNUP--
                  AppButtons.secondary(
                    label: "SIGNUP",
                    onPressed: () {
                      context.pushReplacement('/signup');
                    },
                  ),
                  SizedBox(height: 18.h),
                  //--OR--
                  Row(
                    children: [
                      Expanded(child: Divider(color: Kcolors.stroke)),
                      Text('  or  ', style: KtextStyles.subtitleSmall),
                      Expanded(child: Divider(color: Kcolors.stroke)),
                    ],
                  ),
                  SizedBox(height: 18.h),

                  //--GOOGLE--
                  AppButtons.secondary(
                    icon: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(Kimages.google, width: 30.w),
                        SizedBox(width: 10.w),
                        Text(
                          "Continue with Google",
                          style: KtextStyles.subtitleLarge,
                        ),
                      ],
                    ),

                    onPressed: () {
                      //TODO: GOOGLE SIGNUP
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
