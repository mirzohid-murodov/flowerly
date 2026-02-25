import 'package:auth_with_strapi/src/core/constants/color/app_colors.dart';
import 'package:auth_with_strapi/src/core/router/app_routes.dart';
import 'package:auth_with_strapi/src/core/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Image.asset(
              'assets/images/scaffold.png',
              height: MediaQuery.sizeOf(context).height,
              width: double.infinity,
              fit: BoxFit.fill
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Welcome to",
                      style: GoogleFonts.merriweather(
                        color: AppColors.black,
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 28, bottom: 94),
                      child: Text(
                        "Flowerfly!",
                        style: GoogleFonts.pacifico(
                          color: AppColors.darkGreen,
                          fontSize: 50,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 1.04,
                        ),
                      ),
                    ),
                    AppButton(
                      onTap: () {},
                      buttonColor: AppColors.light,
                      textColor: AppColors.black,
                      label: "Join Us",
                    ),
                    AppButton(
                      onTap: () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          AppRoutes.register,
                          (_) => false,
                        );
                      },
                      label: "Continue",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
