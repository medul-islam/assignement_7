import 'package:flutter/material.dart';

class ButtonWidgets {
  static final ButtonStyle1 = ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      foregroundColor: Colors.white,
  shape: RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(10)
  )
      );
  static final ButtonStyle2 = ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
      )
  );
  static final ButtonStyle3 = ElevatedButton.styleFrom(
      backgroundColor: Color(0xff3B2F2F),
      minimumSize: Size(239, 70),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
      )
  );
}