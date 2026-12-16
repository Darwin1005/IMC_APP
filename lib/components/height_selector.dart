import 'package:material_ui/material_ui.dart';
import 'package:tools_android/core/app_colors.dart';
import 'package:tools_android/core/text_style.dart';

class HeightSelector extends StatefulWidget {
  final double selectedHeight;
  final Function(double) onHeightChange;
  const HeightSelector({
    super.key,
    required this.selectedHeight,
    required this.onHeightChange,
  });

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,

          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text("Altura", style: TextStyles.bodyText),
              Text(
                "${widget.selectedHeight.toStringAsFixed(0)} cm",
                style: TextStyles.bodyText,
              ),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.backgroundComponent,

                  borderRadius: BorderRadius.circular(18),
                ),
                child: Slider(
                  value: widget.selectedHeight,
                  onChanged: (newHeight) {
                    setState(() {
                      widget.onHeightChange(newHeight);
                    });
                  },
                  min: 120,
                  max: 220,
                  divisions: 100,
                  label: "${widget.selectedHeight}",
                  activeColor: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
