import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

class LanguageProvider extends ChangeNotifier {
  String _currentLang = "bn";

  String get currentLang => _currentLang;

  void changeLang(String lang,BuildContext context) {
    if(lang == "en_US"){
      context.setLocale(Locale("en","US"));
      _currentLang = "en_US";
    }else{
      context.setLocale(Locale("bn"));
      _currentLang = "bn";
    }

    notifyListeners();
  }
}
