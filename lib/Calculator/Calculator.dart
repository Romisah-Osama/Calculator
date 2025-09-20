import 'package:calculator/Calculator/custombtn.dart';
import 'package:flutter/material.dart';

import '../core/theme/AppCustomColor.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String number = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
                children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        textAlign:TextAlign.end ,
                        number,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 50,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
              flex: 3,
              child: SizedBox(
                width: double.infinity,
                child: Column(
                          children: [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: CustomBTN(title: 'AC',color: AppColors.lightgray,textcolor:AppColors.white ,onTap:Delelte)),
                      Expanded(child: CustomBTN(title: '',color: AppColors.lightgray,textcolor:AppColors.white ,onTap:backSide)),
                      Expanded(child: CustomBTN(title: '/',color: AppColors.darkblue,textcolor:AppColors.white ,onTap:onOpTap)),
                      Expanded(child: CustomBTN(title: '*',color: AppColors.darkblue,textcolor:AppColors.white ,onTap:onOpTap)),
                    ],
                  ),
                ),
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(child: CustomBTN(title: '7',color: AppColors.gray,onTap:onNumberTap)),
                                  Expanded(child: CustomBTN(title: '8',color: AppColors.gray,onTap:onNumberTap)),
                                  Expanded(child: CustomBTN(title: '9',color: AppColors.gray,onTap:onNumberTap)),
                                  Expanded(child: CustomBTN(title: '-',color: AppColors.darkblue,textcolor:AppColors.white ,onTap:onOpTap)),
                                ],
                              ),
                            ),

                            Expanded(
                              flex: 3,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Column(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Expanded(child: CustomBTN(title: '4',color: AppColors.gray,onTap:onNumberTap)),
                                              Expanded(child: CustomBTN(title: '5',color: AppColors.gray,onTap:onNumberTap)),
                                              Expanded(child: CustomBTN(title: '6',color: AppColors.gray,onTap:onNumberTap)),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Expanded(child: CustomBTN(title: '1',color: AppColors.gray, onTap:onNumberTap)),
                                              Expanded(child: CustomBTN(title: '2',color: AppColors.gray,onTap:onNumberTap)),
                                              Expanded(child: CustomBTN(title: '3',color: AppColors.gray,onTap:onNumberTap)),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Expanded(
                                                  flex: 2,
                                                  child: CustomBTN(title: '0',color: AppColors.gray,onTap:onNumberTap)),
                                              Expanded(child: CustomBTN(title: '.',color: AppColors.gray ,onTap:onNumberTap,)),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Expanded(child: CustomBTN(title: '+',color: AppColors.darkblue,textcolor:AppColors.white ,onTap:onOpTap)),
                                        Expanded(child: CustomBTN(title: '=',color: AppColors.lightblue,textcolor:AppColors.white, onTap:onEqualTap  ,)),

                                      ],
                                    ),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
              ))
                ],
              ),
        ));

  }
String leftSide= '';
  String rightSide = '';
  String Operator = '';
  String result ='';
  void onNumberTap(String value){
    if(leftSide == number)
      number = '';
    number += value;
    setState(() {

    });
  }
  void onOpTap(String op){

    if(Operator.isEmpty){
      Operator = op;
      leftSide = number;
      number = '';
      setState(() {
      });
    }
    else{
      rightSide=number;
      if(Operator == '+')
      number = (double.parse(leftSide) + double.parse(rightSide)).toString();
      if(Operator == '-')
        number = (double.parse(leftSide) - double.parse(rightSide)).toString();
      if(Operator == '*')
        number = (double.parse(leftSide) * double.parse(rightSide)).toString();
      if(Operator == '/')
        number = (double.parse(leftSide) / double.parse(rightSide)).toString();
      leftSide = number;
      Operator = op;
      setState(() {
      });
    }
  }
  void backSide(value){
    number = number.substring(0,number.length-1);
    setState(() {
    });
  }
  void Delelte(String value){
    leftSide ='';
    rightSide ='';
    number='';
    Operator ='';
    setState(() {

    });
  }
  void onEqualTap(String value){
    if(Operator.isEmpty){
        return ;
    }else{
      onOpTap(Operator);
      Operator = '';
    }
  }
}
