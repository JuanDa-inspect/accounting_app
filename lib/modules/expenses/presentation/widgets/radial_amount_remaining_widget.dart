import 'package:accounting_app/config/config.dart';
import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class RadialAmountRemainingWidget extends StatelessWidget {
  final double maxValue;
  final double value;

  const RadialAmountRemainingWidget({
    super.key,
    required this.maxValue,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();

    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.75,
      height: MediaQuery.of(context).size.height * 0.4,
      child: SfRadialGauge(
        enableLoadingAnimation: true,
        axes: [
          RadialAxis(
            minimum: 0,
            maximum: maxValue.truncateToDouble(),
            showLabels: false,
            showTicks: false,
            startAngle: 270,
            endAngle: 270,
            useRangeColorForAxis: true,
            axisLineStyle: AxisLineStyle(
              thickness: 0.2,
              color: themeCubit.tertiaryColor,
              thicknessUnit: GaugeSizeUnit.factor,
            ),
            annotations: [
              GaugeAnnotation(
                widget: Text(
                  "Te quedan \n${HumanFormats.money(value.toString())}",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                angle: 90,
              ),
            ],
            pointers: [
              RangePointer(
                value: value,
                width: 0.2,
                sizeUnit: GaugeSizeUnit.factor,
                cornerStyle: CornerStyle.bothFlat,
                color: themeCubit.primaryColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
