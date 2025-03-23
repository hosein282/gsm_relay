import 'package:flutter/material.dart';

import '../../data/constants/constants.dart';

Widget buildSettingRow(String title, Function(bool) onChange, dynamic value) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      value.runtimeType == int
          ? Padding(
        padding: const EdgeInsets.only(left: 16.0, bottom: 16.0),
        child: Text(value.toString()),
      )
          : value.runtimeType == bool
          ? Switch.adaptive(value: value, onChanged: onChange)
          : SizedBox(
        height: 44,
      ),
      Text(
        title,
        style: TextStyle(color: dark_black, fontSize: 14),
      ),
    ],
  );
}
