import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/theme/AppCustomColor.dart';

class CustomBTN extends StatelessWidget {
   String title;
  final Color color;
   final Color textcolor;
   Function(String value) onTap;

   CustomBTN({super.key, required this.title, this.color = AppColors.gray ,this.textcolor = AppColors.lightblue,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        splashColor: textcolor,
        overlayColor:WidgetStatePropertyAll(textcolor) ,
        onTap: (){
            onTap(title);
        },
        child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: color.withOpacity(.7),
            ),
            padding: EdgeInsets.all(16),
            child:Center(
          child:title.isEmpty?Icon(Icons.backspace_outlined,color: textcolor,size: 39,):Text(
          title,
          style: TextStyle(color:textcolor,fontSize: 30,fontWeight: FontWeight.bold),
        ),
        ),),
      ),
    );
  }
}
