


import 'dart:ui';

const weekDays = [
  "شنبه",
  "یکشنبه",
  "دوشنبه",
  "سه شنبه",
  "چهارشنبه",
  "پنج شنبه",
  "جمعه",
];

RegExp persianReg = RegExp("^[\u0600-\u06FF\uFB8A\u067E\u0686\u06AF\u200C\u200F]+\$");

const perHours = [1,2,4,6,8,12];

const base =  Color(0xFFFFFFFF);
const primary =  Color(0xFFFB7B7B);
const blue =  Color(0xFFEBE8E6);
const black =  Color(0xFF7285D9);
const dark_black =  Color(0xFF2C2A29);

const white =  Color(0xFFfffff);
const dark_blue =  Color(0xFF003566);


enum TimerType { interval, startStop, disable }
// enum SmsStatus  {loading, completed,failed}



const relayLabel = {1:"A" , 2:"B" , 3:"C", 4: "D"};