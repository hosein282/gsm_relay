import 'package:encrypt/encrypt.dart';


// const dev = false;
// const String baseUrl = dev?  "http://localhost:3000/" : "https://app.viio.info/";


//
// const String baseUrl = 'https://fvmywkpdsyvpxouoxbym.supabase.co';
// const supabaseKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZ2bXl3a3Bkc3l2cHhvdW94YnltIiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzE3NTEwMjIsImV4cCI6MjA0NzMyNzAyMn0.0dDd60xMkAau65WzjKwoOzfr2Fmw73fiyBW5LR-AK94";

final key = Key.fromUtf8('01234567891234567890123456789012'); // 32 بایت برای AES-256
final iv = IV.fromUtf8('012345678912'); // 16 بایت IV

enum MqttEvent { io, report, label, timer, scn,scnState, pwm, rfReg, rfDel, admins ,setting,rfList,regSensor,inType}


const SIGN_UP = "api/auth/register";
const VERIFY = "api/auth/verify";
const SET_PASS = "api/auth/set-pass";
const PATCH_PROFILE = "api/auth/update";
const FORGET = "api/auth/forgot-password";
const VERIFY_FORGET = "api/auth/verify-forget";
const RESET = "api/auth/reset-password";
const SIGN_IN = "api/auth/login";
const ADD_DEVICE = "api/device";
const CREATE_PAYMENT = "api/payment/create";
const CAMPAIGNS = "api/campaigns/";
const DEL_CAMPAIGNS = "api/campaigns/delete/";
const MY_CAMPAIGNS = "api/campaigns/my/campaigns";
const DEVICE_CONFIG = "api/device/config";
const UPDATE_DEVICE = "api/device";
const DEVICE_LOG = "api/device/logDate";
const DEL_DEVICE = "api/device/delete";
const DEVICE_MODELS = "/config";
