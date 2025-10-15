import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Loader extends StatelessWidget{
  final Color color;
  final double size;
  Loader({required this.color,this.size=40.0});
  @override
  Widget build(BuildContext context)
  {
    return Container(
      child: Center(
        child: SpinKitFadingCircle(
          color: color,
          size: size,
        ),
      ),
    );
  }

}