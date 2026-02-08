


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
const base2 =  Color(0xffdddddd);
const primary =  Color(0xFFFB7B7B);
const primary2 =  Color(0xFF830000);
const blue =  Color(0xFF20CBF7);
const blue2 =  Color(0xFF2084F7);
const black =  Color(0xFF7285D9);
const grey =  Color(0xFF707070);

const dark_black =  Color(0xFF2C2A29);
const base_blue =  Color(0xFF3d5a80);
const button_blue =  Color(0xffbbd7f8);
const dark_sharp =  Colors.black26;

const white =  Color(0xFFffffff);
const white2 =  Color(0xfffdfdfd);
const gr1 =  Color(0xFF699c78);
const gr4 =  Color(0xFF00DC49);
const gr3 =  Color(0xFFFF808F);
const gr2 =  Color(0xFF699c78);
const org1 =  Color(0xFFF48D05);
const org2 =  Color(0xFFEFC23B);
const dark_blue =  Color(0xFFadb5bd);
const button_1 =  Color(0xFF6C8CBD);
const button_2 =  Color(0xFF4C5D75);
const button_3 =  Color(0xFFAAABAB);
const button_4 =  Color(0xFF454545);
const button_5 =  Color(0xFF244E88);
const button_6 =  Color(0xFF606470);
const button_7 =  Color(0xFFeeeeee);
const button_8 =  Color(0xFFffffff);
const navbar =  Color(0xFFffffff);
const white_blue = Color(0xFFF1F1F1);
const white_blue2 = Color(0xFFE8ECFF);
const sharp =  Color(0xFF212529);
const sharp_2 =  Colors.black54;
const gradienr_1 =  Color(0xFFBBBBBB);
const gradienr_2 =  Color(0xFFF1F1F1);
const gradienr_3 =  Color(0xFFF3F3F3);
const gradienr_4 =  Color(0xFF808080);
const gradienr_5 =  Color(0xFFE6E6E6);
const gradienr_6 =  Color(0xFFF7F7F7);

const myWhite = Color(0xFFfaf9f9);
const green_gr1 = Color(0xff1E3033);
const green_gr2 = Color(0xff5A8F99);
const green = Color(0xff5A8F99);
const text =  Color(0xFF1E4278);

const bg2 =  Color(0xFF0466c8);

const b1 =  Color(0xFFFFF9E9);
const b2 =  Color(0xFFfffee4);
const b3 =  Color(0xffeff0ff);



enum TimerType {temp, interval, startStop,cyclic, disable }
enum InputsVariables {digital,analog,  }
enum InputType {high , low }
enum OutputType {latch, delay,instant  }
enum NoticeType {off,sms,call  }
enum Conditions {gte,lte }
enum ConditionType {digital, analog,temp,output  }
enum SmsState  {sent, delivered,complete}
enum TempType {fan, heater }
enum TempSensor {a,b,c  }


const outType = {
  OutputType.latch : "قفل",
  OutputType.delay : "تایمر",
  OutputType.instant : "لحظه ای",

};

const actionTimes = [3,5,10,15,30,45,60];


const relayLabel = {1:"A" , 2:"B" , 3:"C", 4: "D"};

const List<Map<String,dynamic>> type = [

  {
    "name" : "switch" ,
    "label" : "کلید" ,
    "icon" :  Icons.power_settings_new_rounded,
    "color" : "FFFFFF",
    "bg" : "asset/img/bg5.png"
  },
  {
    "name" : "pwm" ,
    "label" : "دیمر" ,
    "icon" : Icons.speed,
    "color" : "FFFFFF",
    "bg" : "asset/img/bg5.png"
  },
  {
    "name" :"light" ,
    "label" :"روشنایی" ,
    "icon" : Icons.tungsten_outlined,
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

enum CampaignStatus {
  ACTIVE,
  INACTIVE,
  COMPLETED,
  SUSPENDED,
  DRAFT
}

enum CampaignCategory {
  GHADIR,
  LOAN,
  CHARITY,
  SACRIFACE,
  OTHER
}

var campaignCategory = {
  CampaignCategory.GHADIR : "اطعام غدیر",
  CampaignCategory.LOAN : "قرض الحسنه",
  CampaignCategory.CHARITY : "صدقه",
  CampaignCategory.SACRIFACE : "قربانی",
  CampaignCategory.OTHER : "سایر",

} ;
enum PaymentStatus {
  PENDING,
  PAID,
  FAILED,
  CANCELLED,
  REFUNDED,
  VERIFIED
}

enum PaymentMethod {
  CARD,
  WALLET,
  BANK_TRANSFER,
  ONLINE,
  CASH,
  OTHER
}

enum DonationType {
  PUBLIC,
  ANONYMOUS,
  PRIVATE
}

const colorBox = ["ef233c", "8d99ae","8d99ae","8d99ae"];
// const colorBox = ["6DB7D2", "FFCE5D","9CD8BC","FF816B"];