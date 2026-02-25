import 'package:auth_with_strapi/src/features/auth/widget/auth_logo_child_widget.dart';
import 'package:flutter/material.dart';

class AuthLogoWidget extends StatelessWidget {
  const AuthLogoWidget({
    super.key,
    required this.googleTap,
    required this.appleTap,
    required this.fbTap,
  });

  final VoidCallback googleTap;
  final VoidCallback appleTap;
  final VoidCallback fbTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AuthLogoChildWidget(
          onTap: googleTap,
          iconLocation: "assets/icons/googleLogo.svg",
        ),
        AuthLogoChildWidget(
          onTap: appleTap,
          iconLocation: "assets/icons/appleLogo.svg",
        ),
        AuthLogoChildWidget(
          onTap: fbTap,
          iconLocation: "assets/icons/fbLogo.svg",
        ),
      ],
    );
  }
}
