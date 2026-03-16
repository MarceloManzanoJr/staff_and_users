import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';


class ASvgImage extends StatelessWidget{

  final String asset;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Color? color;

  const ASvgImage({
    super.key,
    required this.asset,
    this.height,
    this.width,
    this.fit = BoxFit.contain,
    this.color
  });


  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      asset,
      height: height,
      width: width,
      fit: fit,
      colorFilter:
          color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,

    );
  }

}