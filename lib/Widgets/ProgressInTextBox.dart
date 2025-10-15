import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:library_management_system/Loader.dart';

import '../Utils/colors.dart';

class LoadingMessageWidget extends StatelessWidget{
  final String message;
  final IconData icon;
  final bool isLoading;
  const LoadingMessageWidget({
    Key? key,
    required this.message,
     this.icon = Icons.warning,
    required this.isLoading,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appColor = AppColor();
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: appColor.employee_btn_color)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                message,
                style: TextStyle(
                  fontSize: 14,
                  // fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          if (isLoading)
            SizedBox(
              width: 40,
              height: 22,
              child:SpinKitFadingCircle(
                color: Colors.black,
                size: 28,
              ),
            ),
        ],
      ),
    );
  }
  }