import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

import '../../data/constants/constants.dart';

class RCustomPainter extends CustomPainter {
  final d = 64.0;
  final r = 15.0;
  final corners = 64.0;
  final padding = 0.0;

  double position;

  double startPoint = 0.76;
  double endPoint = 0.0;
  Color color;

  RCustomPainter({this.position = 0.5, this.color = white});

  @override
  void paint(Canvas canvas, Size size) {
    double width = size.width - padding;
    double height = size.height - padding;

    startPoint = width * position;
    endPoint = startPoint + d;

    Rect topRight = Rect.fromLTWH(width - corners, padding, corners, corners);
    Rect bottomRight = Rect.fromLTWH(width - (corners+50), height - (corners+25), corners+50, (corners+25));
    Rect middleRight = Rect.fromLTWH((width /2)+ (corners-5), height - corners, corners, corners);
    Rect middleLeft = Rect.fromLTWH((width /2)- ((corners*2 -5)), height - corners, corners, corners);
    Rect bottomLeft = Rect.fromLTWH(padding, height - (corners +25), (corners+50), (corners+25));
    Rect topLeft = Rect.fromLTWH(padding, padding, corners, corners);

    Rect rectMiddle = Rect.fromLTWH(width /(2 )-corners, height - (d), corners *2 , d * 2 );
    Rect rectLeft = Rect.fromLTWH(padding - (d), startPoint, d * 2, d * 2);

    Path path_0 = Path();
    path_0.moveTo(0, padding);
    path_0.lineTo(width , padding);
    // path_0.arcTo(topRight, 3 * (pi / 2), pi / 2, false);

    path_0.lineTo(width, height - r);
    path_0.arcTo(bottomRight, 0, pi / 2, false);

    path_0.lineTo(width, height);
    //
    path_0.arcTo(middleRight,pi / 2, pi / 2, false);


    path_0.arcTo(rectMiddle, 4 * (pi / 2) -0.3, -pi +0.5, false);

    path_0.arcTo(middleLeft, 0, pi / 2, false);

    path_0.lineTo(d, height);
    path_0.arcTo(bottomLeft, pi / 2, pi / 2, false);

    path_0.lineTo(padding, r);
    // path_0.arcTo(topLeft, pi, pi / 2, false);
    path_0.close();

    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
     paint_0_fill = Paint()..shader =ui.Gradient.linear(
      ui.Offset(width/2,height),
       ui.Offset(width/2,0),

      [
        button_1.withOpacity(1.0),
        button_1.withOpacity(0.7),
      ],
    );

    paint_0_fill.color = color;

    canvas.drawShadow(path_0, color, 5, true);
    canvas.drawPath(path_0, paint_0_fill);

    // canvas.drawShadow(path_0, color, 10, true);
    // canvas.drawPath(path_0, paint_0_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
