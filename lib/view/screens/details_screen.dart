import 'package:flutter/material.dart';
import 'package:store/core/color_app.dart';
import 'package:store/view/widget/product_details.dart';
import '../../models/products.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, });
  //final Product product;
  @override
  Widget build(BuildContext context) {
    Size height = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: ColorApp.kPrimaryColor,
      appBar: AppBar(
        backgroundColor: ColorApp.kBackgroundColor,
      ),
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: height.height/1.9,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),),
                  color: ColorApp.kBackgroundColor
                ),
                child:  ProductDetails(image: "assets/camera.png",),
              ),
            ],
          )
        ],
      )
    );
  }
}
