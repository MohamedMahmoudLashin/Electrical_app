import 'package:flutter/material.dart';
import 'package:store/core/color_app.dart';
import 'package:store/models/products.dart';
import 'package:store/view/widget/custom_appbar.dart';
import 'package:store/view/widget/custom_design.dart';

import 'details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorApp.kPrimaryColor,
      appBar: CustomAppbar(),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 70),
                  decoration: BoxDecoration(
                    color: ColorApp.kBackgroundColor,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(40),
                      topLeft: Radius.circular(40),
                    ),
                  ),
                ),
                ListView.builder(
                    itemCount: products.length,
                    itemBuilder: (context,i)=>CustomDesign(
                      itemIndex: i,
                      product: products[i],
                    press: (){
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context)=>DetailsScreen())
                        );
                    },)),
              ],
            ),
          ),
        ],
      )
    );
  }
}
