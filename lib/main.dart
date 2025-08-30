import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:newsify2/core/style/theming.dart';
import 'package:newsify2/views/article_view.dart';
import 'package:newsify2/views/home_view.dart';

void main() {
  WidgetsBinding widgetsFlutterBinding =
      WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsFlutterBinding);
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _NewsifyState();
}

class _NewsifyState extends State<MyApp> {
  @override
  initState() {
    super.initState();
    initialization();
  }

  initialization() async {
    await Future.delayed(Duration(seconds: 3));
    FlutterNativeSplash.remove();
  }

  ThemeMode appMode = ThemeMode.system;

  void switching() {
    selectedTheme = !selectedTheme;
    selectedTheme ? appMode = ThemeMode.light : appMode = ThemeMode.dark;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomeView.routeName: (context) =>
            HomeView(onSwitch: switching, selectedMode: appMode),
        ArticleView.routeName: (context) => ArticleView(),
      },
      initialRoute: HomeView.routeName,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: appMode,
    );
  }
}
