import 'package:flutter/material.dart';

import '../../data/constants/constants.dart';
import 'font_family.dart';

TextStyle titleStyle = TextStyle(fontSize: 14, color: black,fontFamily: MyFont.bold);
TextStyle descStyle = TextStyle(fontSize: 12, color: dark_black, fontWeight: FontWeight.w900,
    fontFamily: MyFont.regular
);
MenuStyle menuStyle = MenuStyle(
  backgroundColor: WidgetStatePropertyAll(base2), fixedSize: WidgetStatePropertyAll(Size(340, 240),

),);

InputDecorationTheme dropDownDecoration = InputDecorationTheme(
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(4),
    borderSide: const BorderSide(
      color: black,
      width: 1,
    ),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(4),
    borderSide: const BorderSide(
      color: grey,
    ),
  ),
  focusColor:black,
  hintStyle: TextStyle(color: base_blue),
);

InputDecoration inputDecoration({required String title, FocusNode? focusNode, Color? bgColor}) {
  return InputDecoration(
    labelText: title,
    alignLabelWithHint: true,
    labelStyle: TextStyle(
      fontFamily: MyFont.regular,
      fontSize: 12,
      color: (focusNode?.hasFocus ?? false) ? Colors.black : Colors.black87,
      fontWeight: FontWeight.bold,
    ),
    enabledBorder: inputBorder,
    focusedBorder: focusBorder,
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(
        color: grey,
      ),
    ),
    filled: false,
    fillColor: bgColor ?? black,

    contentPadding: const EdgeInsets.symmetric(
      vertical: 14,
      horizontal: 16,
    ),
  );


}

InputBorder inputBorder = OutlineInputBorder(
  borderRadius: BorderRadius.circular(2.0),
  borderSide: BorderSide(
    color:grey,
    width: 1.0,
  ),
);
InputBorder focusBorder =OutlineInputBorder(
  borderRadius: BorderRadius.circular(2.0),
  borderSide: BorderSide(
    color: black,
    width: 1.0,
  ),
);