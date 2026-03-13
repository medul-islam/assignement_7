import 'package:flutter/material.dart';

class SpicySlider extends StatefulWidget {
  const SpicySlider({super.key});

  @override
  State<SpicySlider> createState() => _SpicySliderState();
}

class _SpicySliderState extends State<SpicySlider> {

  double value = 0.4;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text("Spicy"),

        SliderTheme(
          data: SliderTheme.of(context).copyWith(

            trackHeight: 7,

            thumbShape: const RoundSliderThumbShape(
              enabledThumbRadius: 10, // button size
            ),

            overlayShape: const RoundSliderOverlayShape(
              overlayRadius: 10,
            ),

            activeTrackColor: Colors.red,
            inactiveTrackColor: Colors.grey.shade300,

            thumbColor: Colors.red,
          ),

          child: Slider(
            value: value,
            min: 0,
            max: 1,
            onChanged: (v) {
              setState(() {
                value = v;
              });
            },
          ),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Mild", style: TextStyle(color: Colors.green)),
            SizedBox(width: 100,),

            Text("Hot", style: TextStyle(color: Colors.red)),
          ],
        )

      ],
    );
  }
}