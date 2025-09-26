import 'package:firebase/Add.dart';
import 'package:firebase/Enter.dart';
import 'package:firebase/Firstsrn.dart';
import 'package:firebase/botnavi.dart';
import 'package:firebase/example2.dart';
import 'package:firebase/firebase_options.dart';
import 'package:firebase/homepg.dart';
import 'package:firebase/imgpik.dart';
import 'package:firebase/netflix.dart';
import 'package:firebase/place2.dart';
import 'package:firebase/placement%20task/image.dart';
import 'package:firebase/placement%20task/list.dart';
import 'package:firebase/placement%20task/login.dart';
import 'package:firebase/placement%20task/friday.dart';
import 'package:firebase/pp.dart';
import 'package:firebase/pp2.dart';
import 'package:firebase/screen1.dart';
import 'package:firebase/splash.dart';
import 'package:firebase/example.dart';
import 'package:firebase/vi.dart';
import 'package:firebase/vi1.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Pp3.dart';
import 'Screen3.dart';
import 'data.dart';
import 'firebase_options.dart';

Future<void> main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(ChangeNotifierProvider(create: (context)=>ThemePr(),
     child:  MyApp()));
}

class MyApp extends StatelessWidget {
  void main() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
    runApp(MyApp());
  }


  @override
  Widget build(BuildContext context) {
      var themePro = Provider.of<ThemePr>(context);
    return MaterialApp(

     debugShowCheckedModeBanner: false,
         theme: themePro.darkmode ? ThemeData.dark() : ThemeData.light(),

      home: Front(),
    );
  }
}
class ThemePr extends ChangeNotifier {
  bool darkmode = true;

  ThemePr() {
    loadTheme();
  }

  void update({required bool dark}) async {
    darkmode = dark;
    notifyListeners();
    final Prefs = await SharedPreferences.getInstance();
    await Prefs.setBool('isDarkMode', darkmode);
  }

  void loadTheme() async {
    final Prefs = await SharedPreferences.getInstance();
    darkmode = Prefs.getBool('isDarkMode') ?? true;
    notifyListeners();
  }
}