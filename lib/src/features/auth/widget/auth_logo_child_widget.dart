import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/color/app_colors.dart';

class AuthLogoChildWidget extends StatelessWidget {
  const AuthLogoChildWidget({
    super.key,
    required this.onTap,
    required this.iconLocation,
  });

  final VoidCallback onTap;
  final String iconLocation;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        width: 102,
        decoration: BoxDecoration(
          color: AppColors.lightGrey,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(child: SvgPicture.asset(iconLocation)),
      ),
    );
  }
}
