import 'package:material_ui/material_ui.dart';
import 'package:tools_android/core/app_colors.dart';
import 'package:tools_android/core/text_style.dart';
import 'package:tools_android/screens/home_screen.dart';

class ImcResultScreen extends StatelessWidget {
  final double height;
  final int weight;
  const ImcResultScreen({
    super.key,
    required this.height,
    required this.weight,
  });

  @override
  Widget build(BuildContext context) {
    double heightMetro = height / 100;
    double imcResult = weight / (heightMetro * heightMetro);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(backgroundColor: AppColors.primary),
      body: bodyResult(imcResult: imcResult, context: context),
    );
  }

  Padding bodyResult({
    required double imcResult,
    required BuildContext context,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text("Tu Resultado", style: TextStyles.bodyText),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,

                    children: [
                      Text(
                        getTitleByImc(imcResult),
                        style: TextStyle(
                          color: getColorByImc(imcResult),
                          fontSize: 20,
                        ),
                      ),

                      Text(
                        imcResult.toStringAsFixed(2),
                        style: TextStyle(color: Colors.white, fontSize: 28),
                      ),

                      Text(
                        textAlign: TextAlign.center,
                        getDescriptionByImc(imcResult),
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              height: 40,
              width: double.infinity,
              child: ElevatedButton(
                style: ButtonStyle(
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8),
                    ),
                  ),
                  backgroundColor: WidgetStateProperty.all(AppColors.primary),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Finalizar", style: TextStyles.bodyText),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color getColorByImc(double imcResult) {
    return switch (imcResult) {
      < 18.5 => Colors.blue,
      < 24.9 => Colors.green,
      < 29.99 => Colors.orange,
      _ => Colors.red,
    };
  }

  String getTitleByImc(double imcResult) {
    return switch (imcResult) {
      < 18.5 => "Imc Bajo",
      < 24.9 => "Imc Normal",
      < 29.99 => "Sobrepeso",
      _ => "Obesidad",
    };
  }

  String getDescriptionByImc(double imcResult) {
    return switch (imcResult) {
      < 18.5 => "Tu Imc esta por debajo de lo normal.",
      < 24.9 => "Tu Imc es el adecuado.",
      < 29.99 => "Tu Imc nos muestra sobrepeso.",
      _ => "El Imc muestra obesidad, consulta con un especialista.",
    };
  }
}
