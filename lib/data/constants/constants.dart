


import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

const weekDays = [
  "شنبه",
  "یکشنبه",
  "دوشنبه",
  "سه شنبه",
  "چهارشنبه",
  "پنج شنبه",
  "جمعه",
];

RegExp persianReg = RegExp('^[\u0600-\u06EF\ ]*\$');

const perHours = [1,2,4,6,8,12];

const base =  Color(0xFFeeeeee);
const primary =  Color(0xFFFB7B7B);
const blue =  Color(0xFF20CBF7);
const black =  Color(0xFF7285D9);
const grey =  Color(0xFF707070);

const dark_black =  Color(0xFF2C2A29);
const base_blue =  Color(0xFF3d5a80);

const white =  Color(0xFFffffff);
const dark_blue =  Color(0xFFadb5bd);


enum TimerType {temp, interval, startStop, disable }
enum InputType {disable,security, pump }
enum TempType {fan, heater }
enum SmsState  {sent, delivered,complete}



const relayLabel = {1:"A" , 2:"B" , 3:"C", 4: "D"};

const List<Map<String,dynamic>> type = [
  {
    "name" : "switch" ,
    "label" : "کلید" ,
    "icon" : Icons.power_settings_new_rounded,
    "color" : "FFFFFF",
    "bg" : "asset/img/bg5.png"
  },
  {
    "name" :"light" ,
    "label" :"روشنایی" ,
    "icon" : Icons.light,
    "color" : "9CD8BC",
    "bg" : "asset/img/bg2.png"

  },
   {
     "name" : "cooler",
     "label" : "سرمایش",
     "icon" : Icons.ac_unit,
    "color" : "6DB7D2",
     "bg" : "asset/img/bg4.png"

  },

  {
    "name" : "heater",
    "label" : "گرمایش",
    "icon" : Icons.local_fire_department_rounded,
    "color" : "6DB7D2",
    "bg" : "asset/img/bg6.png"

  },
  {
    "name" : "pump",
    "label" : "پمپ",
    "icon" : Icons.water_drop_outlined,
    "color" : "9CD8BC",
    "bg" : "asset/img/bg1.png"

  },
  {
    "name" : "alarm" ,
    "label" : "آژیر" ,
    "icon" : Icons.security,
    "color" : "FFCE5D",
    "bg" : "asset/img/bg3.png"

  },
];

const colorBox = ["6DB7D2", "FFCE5D","9CD8BC","FF816B"];