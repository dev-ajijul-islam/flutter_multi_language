import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_multi_language/providers/language_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(EasyLocalization(
      path: 'assets/translations',
      supportedLocales: [Locale("en","US"),Locale("bn")],
      fallbackLocale: Locale("bn"),
      startLocale: Locale("bn"),
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => LanguageProvider())],
      child: MaterialApp(
        locale: context.locale,
        supportedLocales: context.supportedLocales,
        localizationsDelegates: context.localizationDelegates,
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: const MyHomePage(title: 'Flutter Demo Home Page'),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("appbar_title").tr(),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .center,
        children: [
          Text("msg", style: TextStyle(fontSize: 30)).tr(),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              spacing: 10,
              children: [
                ListTile(
                  leading: Image.network(
                    "https://www.worldometers.info/img/flags/us-flag.gif",
                    width: 30,
                  ),
                  tileColor: Colors.white,
                  title: Text("English"),
                  trailing: Radio(
                    value: "en_US",
                    groupValue: context.watch<LanguageProvider>().currentLang,
                    onChanged: (value) {
                      context.read<LanguageProvider>().changeLang(value!,context);
                    },
                  ),
                ),
                ListTile(
                  leading: Image.network(
                    "https://www.worldometers.info/img/flags/bg-flag.gif",
                    width: 30,
                  ),
                  tileColor: Colors.white,
                  title: Text("Bangla"),
                  trailing: Radio(
                    value: "bn",
                    groupValue: context.watch<LanguageProvider>().currentLang,
                    onChanged: (value) {
                      context.read<LanguageProvider>().changeLang(value!,context);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
