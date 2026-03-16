import 'package:flutter/material.dart';



class APCustomPainter extends CustomPainter{

  @override 
  void paint (Canvas canvas, Size size){

    Paint paintFill0 = Paint()
    ..color = const Color.fromARGB(255,255,255,255)
    ..style = PaintingStyle.fill
    ..strokeWidth = size.width*0.00
    ..strokeJoin = StrokeJoin.miter;


    Path path_0 = Path();
    path_0.moveTo(size.width*0.09625, size.height*0.234);
    path_0.lineTo(size.width*0.15875, size.height*0.138);
    path_0.lineTo(size.width*0.9075, size.height*0.138);
    path_0.lineTo(size.width*0.9081, size.height*0.73772);
    path_0.lineTo(size.width*0.85, size.height*0.840);
    path_0.lineTo(size.width*0.0925, size.height*0.838);
    path_0.lineTo(size.width*0.09375, size.height*0.842);
    path_0.close();

    canvas.drawPath(path_0, paintFill0);

    Paint paintStroke0 = Paint()
    ..color = const Color.fromARGB(255, 33, 150, 243)
     ..style = PaintingStyle.stroke
    ..strokeWidth = 2;

    canvas.drawPath(path_0, paintStroke0);
 
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate){
    return false;
  }
}