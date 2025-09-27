import 'package:flutter/material.dart';
import 'package:whatsup/utils/color_contraint.dart';
import 'package:whatsup/utils/font_constraint.dart';

Widget calculatorButton(String buttonText, Function() buttonFunc) {
  return InkWell(onTap: (){
   buttonFunc();
  },
    child: Container(margin: EdgeInsets.all(10),padding: EdgeInsets.all(20),
      decoration: BoxDecoration(color: ColorContraint.butttonColor,
        borderRadius: BorderRadius.all(
          Radius.circular(40),
        ),
      ),child: Text(buttonText,style: TextStyle(color: ColorContraint.secondaryTextColor,fontSize: FontConstraint.headingFont),),
    ),
  );
}

class CalculatorButton extends StatelessWidget {
   CalculatorButton({super.key,required this.buttonFunc,required this.buttonText});
Function()    buttonFunc;
String buttonText;
  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: (){
   buttonFunc();
  },
    child: Container(margin: EdgeInsets.all(10),padding: EdgeInsets.all(20),
      decoration: BoxDecoration(color: ColorContraint.butttonColor,
        borderRadius: BorderRadius.all(
          Radius.circular(40),
        ),
      ),child: Text(buttonText,style: TextStyle(color: ColorContraint.secondaryTextColor,fontSize: FontConstraint.headingFont),),
    ),
  );
  }
}