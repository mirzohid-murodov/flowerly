import 'package:auth_with_strapi/src/core/constants/color/app_colors.dart';
import 'package:auth_with_strapi/src/core/constants/validator/validator.dart';
import 'package:auth_with_strapi/src/core/router/app_routes.dart';
import 'package:auth_with_strapi/src/core/widget/app_button.dart';
import 'package:auth_with_strapi/src/features/auth/register/presentation/cubit/register_cubit.dart';
import 'package:auth_with_strapi/src/features/auth/widget/auth_logo_widget.dart';
import 'package:auth_with_strapi/src/features/auth/widget/auth_swap_widget.dart';
import 'package:auth_with_strapi/src/features/auth/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../widget/logo_up_divider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isObscure = true;

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Stack(
          children: [
            Image.asset(
              'assets/images/scaffold.png',
              height: MediaQuery.sizeOf(context).height,
              width: double.infinity,
              fit: BoxFit.fill,
            ),
            BlocConsumer<RegisterCubit, RegisterState>(
              listener: (context, state) {
                if (state.status == RegisterStatus.registered) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.profile,
                    (_) => false,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Successfully registered"),
                      backgroundColor: Colors.blueAccent,
                    ),
                  );
                } else if (state.status == RegisterStatus.error) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.errorText),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              builder: (context, state) {
                return SingleChildScrollView(
                  child: Container(
                    margin: EdgeInsets.fromLTRB(13, 104, 13, 0),
                    padding: EdgeInsets.fromLTRB(22, 51, 22, 0),
                    decoration: BoxDecoration(
                      color: AppColors.white50,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(45),
                        topRight: Radius.circular(45),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Sign Up",
                          style: GoogleFonts.merriweather(
                            color: AppColors.darkGreen,
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 49),
                        Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              CustomTextField(
                                validator: (input) {
                                  if (input == null || input.isEmpty) {
                                    return 'Please enter username';
                                  } else if (input.length <= 3) {
                                    return 'At least, write 4 letters';
                                  }
                                  return null; // Valid input
                                },
                                controller: usernameController,
                                hintText: "Username",
                              ),
                              const SizedBox(height: 23),
                              CustomTextField(
                                validator: (input) {
                                  if (input == null || input.isEmpty) {
                                    return 'Email cannot be empty';
                                  }
                                  final regex = RegExp(Validator.pattern);

                                  return input.isNotEmpty &&
                                          !regex.hasMatch(input)
                                      ? 'Enter a valid email address'
                                      : null;
                                },
                                controller: emailController,
                                hintText: "Email address",
                              ),
                              const SizedBox(height: 23),
                              CustomTextField(
                                validator: (input) {
                                  if (input == null || input.isEmpty) {
                                    return 'Password cannot be empty';
                                  }

                                  if (!Validator.regex.hasMatch(input)) {
                                    return Validator.passText;
                                  }
                                  return null;
                                },
                                controller: passwordController,
                                hintText: "Password",
                                isObscure: isObscure,
                                isPassword: true,
                                onVisibleTap: () {
                                  setState(() {
                                    isObscure = !isObscure;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 23),
                        AppButton(
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              FocusScope.of(context).unfocus();
                              context.read<RegisterCubit>().register(
                                fullname: usernameController.text,
                                password: passwordController.text,
                                email: emailController.text,
                              );
                            }
                          },
                          label: state.status == RegisterStatus.registering
                              ? 'Loading...'
                              : 'Sign Up',
                        ),
                        const LogoDivider(label: "Continue width"),
                        AuthLogoWidget(
                          googleTap: () {},
                          appleTap: () {},
                          fbTap: () {},
                        ),
                        const LogoDivider(label: "OR"),
                        AppButton(
                          onTap: () {},
                          label: "Continue as a guest",
                          buttonColor: AppColors.lightGrey,
                          textColor: AppColors.primary,
                          borderColor: AppColors.primary,
                        ),
                        AuthSwapWidget(
                          firstLabel: "Already have account ? ",
                          secondLabel: "Log in",
                          swapTap: () {
                            Navigator.pushNamed(context, AppRoutes.login);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
