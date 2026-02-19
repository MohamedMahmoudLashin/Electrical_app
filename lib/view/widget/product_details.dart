import 'package:flutter/material.dart';
import 'package:store/core/color_app.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height:50,
      width: 50,
      decoration: BoxDecoration(
        color: ColorApp.kBlueColor,
        borderRadius: BorderRadius.circular(100)
      ),
    );
  }
}
