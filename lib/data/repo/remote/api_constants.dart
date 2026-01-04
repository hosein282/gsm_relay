// import 'package:encrypt/encrypt.dart';

const String baseUrl = "https://app.viio.info/"; // "https://relex.ip-ddns.com/";"https://5.239.20.170:443"
String otaUrl = "http://mandopart.ir/updatev2.bin";
// const String baseUrl= "http://10.0.2.2:3000/";
// const String mqttUrl= "mqtt://192.168.1.35:1883";
// const String mqttUrl = "broker.emqx.io";
const String mqttUrl = "app.viio.info"; //"relex.ip-ddns.com";
//
// const String baseUrl = 'https://fvmywkpdsyvpxouoxbym.supabase.co';
// const supabaseKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZ2bXl3a3Bkc3l2cHhvdW94YnltIiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzE3NTEwMjIsImV4cCI6MjA0NzMyNzAyMn0.0dDd60xMkAau65WzjKwoOzfr2Fmw73fiyBW5LR-AK94";

// final key = Key.fromUtf8('01234567891234567890123456789012'); // 32 بایت برای AES-256
// final iv = IV.fromUtf8('012345678912'); // 16 بایت IV

enum MqttEvent { io, report, label, timer, scn,scnState, pwm, rfReg, rfDel, admins ,setting,rfList,regSensor,inType}

const SIGN_UP = "api/signup";
const VERIFY = "api/verify";
const VERIFY_REG = "api/set-pass";
const FORGET = "api/forgot-password";
const VERIFY_FORGET = "api/verify-forget";
const RESET = "api/reset-password";
const SIGN_IN = "api/signin";
const GET_DEVICES = "api/device";
const ADD_SHARE_DEVICES = "api/device/share";
const GET_SHARED_DEVICES = "api/device/shares";
const GET_DEVICE_SHARES = "api/device/shared";
const DELETE_DEVICE_SHARES = "api/device/delete-share";
const ADD_DEVICE = "api/device";
const DEVICE_CONFIG = "api/device/config";
const UPDATE_DEVICE = "api/device";
const DEVICE_LOG = "api/device/logDate";
const DEL_DEVICE = "api/device/delete";
const DEVICE_MODELS = "/config";
