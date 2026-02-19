import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/core/color_app.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: ColorApp.kPrimaryColor,
      title: Text(
        "مرحبا بكم بمتجر الالكترونيات",
        style: GoogleFonts.getFont('Almarai'),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu),
        )
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
