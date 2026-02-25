import 'package:auth_with_strapi/src/core/constants/color/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.onTap,
    this.buttonColor = AppColors.primary,
    this.textColor = AppColors.white,
    this.borderColor = Colors.transparent,
    required this.label,
  });

  final VoidCallback onTap;
  final Color buttonColor;
  final Color textColor;
  final Color borderColor;
  final String label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      highlightColor: AppColors.light,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: borderColor
          )
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.merriweather(
              color: textColor,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
