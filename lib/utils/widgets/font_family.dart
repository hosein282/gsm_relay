




import 'package:eghame/data/constants/build_config.dart';

class MyFont  {



  static get regular => (BuildConfig.selectedFont == "Vazir" )? "Vazir":  "Shabnam";
  static get bold => (BuildConfig.selectedFont == "Vazir" )? "Vazir_Bold":  "Shabnam_Bold";
  static get digital =>  "DIGITAL";


}

