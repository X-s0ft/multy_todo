import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:multy_todo/res/screens/main_scr.dart';

class SplashScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      // Splash - dynamic type можно собрать всё что душе угодно
      splash: Center(child: Column(children: [Text(''), Text('TODO-шка')])),
      nextScreen: const MainScreen(),
      splashTransition: .scaleTransition,
      pageTransitionType: .rightToLeft,
      backgroundColor: Colors.white,
    );
  }
}
