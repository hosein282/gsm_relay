



import 'config.dart';

class MyFont  {



  static get regular => (Config.selectedFont == "Vazir" )? "Vazir":  "Shabnam";
  static get bold => (Config.selectedFont == "Vazir" )? "Vazir_Bold":  "Shabnam_Bold";
  static get roboto => "Roboto";
  static get digital =>  "DIGITAL";


}

