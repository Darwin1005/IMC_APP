import 'package:material_ui/material_ui.dart';
import 'package:tools_android/core/app_colors.dart';
import 'package:tools_android/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textPrimary,
          title: Text("Imc Calculator"),
        ),
        backgroundColor: AppColors.background,
        body: HomeScreen(),
      ),
    );
  }
}
