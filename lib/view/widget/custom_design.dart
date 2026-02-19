import 'package:flutter/material.dart';
import 'package:store/core/color_app.dart';
import 'package:store/models/products.dart';

class CustomDesign extends StatelessWidget {
  const CustomDesign({super.key, required this.itemIndex, required this.product, required this.press});

  final int itemIndex;
  final Product product;
  final VoidCallback press;
  @override
  Widget build(BuildContext context) {
    Size size= MediaQuery.of(context).size;
    return SafeArea(
      child: Column(
        children: [
          InkWell(
            onTap: press,
            child: Stack(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  height: 190,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Container(
                        height: 160,
                        decoration: BoxDecoration(
                          color: ColorApp.kBackgroundColor,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0, 20),
                              color: Colors.black54,
                              blurRadius: 30,
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                          top: 0,
                          left: 0,
                          child: Container(
                            margin: EdgeInsets.only(right: 20),
                            height: 160,
                            width: 200,
                            child: Image.asset(product.image),)),
                      Positioned(
                          right: 0,
                          bottom: 0,
                          child: SizedBox(
                            height: 136,
                            width: size.width-200,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(product.title,style: Theme.of(context).textTheme.titleLarge,),
                                Text(product.subTitle,style: Theme.of(context).textTheme.titleSmall),
                                Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Container(
                                    width: 90,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: ColorApp.kSecondaryColor,
                                    ),
                                    child:Align(child: Text("${product.price}\$",style: Theme.of(context).textTheme.bodyLarge,),),
                                  ),
                                )
                              ],
                            ),))
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
