import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/color/app_colors.dart';

class AuthSwapWidget extends StatelessWidget {
  const AuthSwapWidget({
    super.key,
    required this.firstLabel,
    required this.secondLabel,
    required this.swapTap
  });

  final String firstLabel;
  final String secondLabel;
  final VoidCallback swapTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 23, bottom: 34),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            firstLabel,
            style: GoogleFonts.merriweather(
              color: AppColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
          TextButton(
            onPressed: swapTap,
            child: Text(
              secondLabel,
              style: GoogleFonts.merriweather(
                color: AppColors.darkGreen,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
