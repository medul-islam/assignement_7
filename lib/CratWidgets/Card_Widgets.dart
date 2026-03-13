
import 'package:assignement_7/CratWidgets/slider_widgets.dart';
import 'package:assignement_7/text_style/app_text_style.dart';
import 'package:flutter/material.dart';

import 'button_widgets.dart';

class CardWidgets extends StatefulWidget {
  const CardWidgets({super.key});

  @override
  State<CardWidgets> createState() => _CardWidgetsState();
}

class _CardWidgetsState extends State<CardWidgets> {

  double spicy = 0.3;
  int counter = 1;
  void increment(){
    counter = counter+1;
    setState(() {

    });
  }

  void decrement(){
    if(counter>1){
      counter = counter-1;
    }

    setState(() {

    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: Image.asset("assets/images/left_back_arrow_icon.png"),
        ),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Center(
              child: SizedBox(
                width: 300,
                child: Image.asset("assets/images/buger_photo.png",fit: BoxFit.contain,),
              ),
            ),
            SizedBox(height: 20),
            Column(
              children: [
                ///Title
                Row(
                  children: [
                    Text("Hamburger Veggie Burger",
                      style: AppTextStyle.titleBlack25,
                    ),
                  ],
                ),
                SizedBox(height: 10),
                /// Ratting
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      color: Colors.orangeAccent,
                      size: 16,
                    ),
                    SizedBox(width: 4,),
                    Text("4.8"),
                    SizedBox(width: 10,),
                    Text("- 14 mins")
                  ],

                ),
                SizedBox(height: 10),
                ///Sub Description
                Text("Enjoy our delicious Hamburger Veggie Burger,"
                    " made with a savory blend of fresh vegetables and herbs,"
                    " topped with crisp lettuce, juicy tomatoes, and tangy pickles,"
                    " all served on a soft, toasted bun.",
                  style: AppTextStyle.titleBlack16,
                ),
                SizedBox(height: 50),
                ///Counter Button
                Row(
                  children: [
                    SpicySlider(),
                    SizedBox(width: 5,),
                    ElevatedButton(
                        onPressed: (){increment();},
                        style: ButtonWidgets.ButtonStyle1,
                        child: Text("+",style: AppTextStyle.titleWhite30,)
                    ),
                    SizedBox(width: 10,),
                    Text("$counter", style: TextStyle(fontSize: 25),),
                    SizedBox(width: 10,),
                    ElevatedButton(
                        onPressed: (){decrement();},
                        style: ButtonWidgets.ButtonStyle1,
                        child: Text("-",style: AppTextStyle.titleWhite30)
                    ),
                  ],
                ),
                SizedBox(height: 70),
                ///price Tag
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 70,
                      width: 104,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          )
                        ]
                      ),
                      child: Text("\$9.99",style: AppTextStyle.titleWhite22,),
                    ),
                    SizedBox(width: 5),

                    TextButton(
                        onPressed: (){},
                        style: ButtonWidgets.ButtonStyle3,
                        child: Text("ORDER NOW",style: AppTextStyle.titleWhite18,)
                    ),

                  ],
                ),
              ],
            )
          ],
        ),
      ),


    );
  }
}
