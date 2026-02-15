import 'dart:ui';

class BuildConfig {
  ///////////// APP SETTING ////////////
  static const int APP_VERSION = 11;
  static const String VERSION_NAME = "0.0.11";
  static const SHOW_LOG = false;
  static const STAGING = false;
  static const DEBUG = true;
  static const STORE = Store.direct;

  ///////////// APP LINKS ////////////

  static const _PROD_BASE_URL =  "https://app.viio.info/";

  // static const _DEV_BASE_URL = "http://192.168.1.103:8080/";
  static const _DEV_BASE_URL ="http://localhost:3000/";
  static const WEBSITE_URL = "https://eghame.com/";


  // static const _DEV_BASE_URL = "https://devsherapp.ariaco.org/final/";
  static String BASE_URL = STAGING ? _DEV_BASE_URL : _PROD_BASE_URL;

  ///////////// NETWORK SETTINGS ////////////
  static const CONNECTION_TIMEOUT = 60000;
  static const RECIEVE_TIMEOUT = 60000;

  ///////////// OTHER SETTINGS ////////////
  static const COUNTRY_CODE = BuildConfig.DEBUG ? "+98" : "+98";
  static const LANG_EN_NAME = "English";
  static const LANG_AR_NAME = "Arabic";
  static const LOCALE = Locale("fa", "IR");
  static const List<Locale> SUPPORTED_LOCALE = [
    Locale("fa", "IR"),
    Locale("en", "US"),
  ];

  static const String selectedFont = "Shabnam";

}

enum Store { cafebazaar, myket, playStore, direct }
