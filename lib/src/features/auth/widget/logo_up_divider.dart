import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/color/app_colors.dart';

class LogoDivider extends StatelessWidget {
  const LogoDivider({
    super.key, required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 23, horizontal: 46),
      child: Row(
        children: [
          Expanded(child: Divider(color: AppColors.light)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Text(
              label,
              style: GoogleFonts.merriweather(
                color: AppColors.darkGreen,
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
          Expanded(child: Divider(color: AppColors.light)),
        ],
      ),
    );
  }
}
