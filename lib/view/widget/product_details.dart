import 'package:flutter/material.dart';
import 'package:store/core/color_app.dart';
import 'package:store/models/products.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Column(
      mainAxisAlignment: .center,
      crossAxisAlignment: .center,
      children: [
        Container(
          height: size.width * .8,
          width: size.width * .8,
          child: Stack(
            alignment: .center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: ColorApp.white,
                  shape: BoxShape.circle,
                ),
                height: size.width * .75,
                width: size.width * .75,
              ),
              Image.asset(
                image,
                height: size.width * 80,
                width: size.width * 80,
                fit: .cover,
              ),
            ],
          ),
        ),
        SizedBox(height: size.width * .1),
        Row(
          mainAxisAlignment: .center,
          children: [
            Container(
              width: size.width * .06,
              height: size.width * .06,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(width: 1, color: ColorApp.kSecondaryColor),
              ),
              child: Padding(
                padding: const EdgeInsets.all(1.5),
                child: Container(
                  width: size.width * .04,
                  height: size.width * .04,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorApp.kSecondaryColor,
                  ),
                ),
              ),
            ),
            SizedBox(width: size.width * .03),
            Container(
              width: size.width * .06,
              height: size.width * .06,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(width: 1, color: ColorApp.kTextLightColor),
              ),
              child: Padding(
                padding: const EdgeInsets.all(1.5),
                child: Container(
                  width: size.width * .04,
                  height: size.width * .04,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorApp.kTextLightColor,
                  ),
                ),
              ),
            ),
            SizedBox(width: size.width * .03),
            Container(
              width: size.width * .06,
              height: size.width * .06,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(width: 1, color: ColorApp.kPrimaryColor),
              ),
              child: Padding(
                padding: const EdgeInsets.all(1.5),
                child: Container(
                  width: size.width * .04,
                  height: size.width * .04,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorApp.kPrimaryColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
