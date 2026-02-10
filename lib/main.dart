import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'providers/game_provider.dart';
import 'screens/home_screen.dart';
import 'constants/app_colors.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set preferred orientations
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  runApp(const DiceoGame());
}

class DiceoGame extends StatelessWidget {
  const DiceoGame({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GameProvider(),
      child: MaterialApp(
        title: 'Diceo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppColors.pepsiBlue,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.pepsiBlue,
            primary: AppColors.pepsiBlue,
            secondary: AppColors.pepsiRed,
          ),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
