import 'package:flutter/material.dart';
import 'package:innolab_app/utils/common/shapes/custom_shape.dart';


class ARpCard extends StatelessWidget{
  final Widget child;
  final double height;
  final double width;

  const ARpCard({
    super.key,
    required this.child,
    required this.height,
    required this.width
  });

  @override
  Widget build(BuildContext context){
    return SizedBox(
      height: height,
      width: width,
      child: CustomPaint(
        painter: APCustomPainter(),
        child: child,
      ),
    );
  }
}