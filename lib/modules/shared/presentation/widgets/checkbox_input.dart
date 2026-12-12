import 'package:accounting_app/modules/shared/domain/entities/options.dart';
import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CheckboxInput extends StatefulWidget {
  final String initialValue;
  final String label;
  final List<Options> options;
  final void Function(String?) onChanged;

  const CheckboxInput({
    super.key,
    required this.initialValue,
    required this.label,
    required this.options,
    required this.onChanged,
  });

  @override
  State<CheckboxInput> createState() => _CheckboxInputState();
}

class _CheckboxInputState extends State<CheckboxInput> {
  String seleccion = "";

  @override
  void initState() {
    super.initState();
    seleccion = widget.initialValue;
  }

  @override
  void didUpdateWidget(covariant CheckboxInput oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.initialValue != oldWidget.initialValue) {
      seleccion = widget.initialValue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();

    return Padding(
      key: widget.key,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 4.0,
            ),
            itemCount: widget.options.length,
            itemBuilder: (context, index) {
              final element = widget.options[index];

              return TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: seleccion == element.value
                      ? themeCubit.primaryColor
                      : themeCubit.backgroundReverseInput,
                  backgroundColor: seleccion == element.value
                      ? themeCubit.primaryColor.withOpacity(0.1)
                      : themeCubit.backgroundInput,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    seleccion = element.value;
                  });
                  widget.onChanged(element.value);
                },
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(element.icon),
                    Text(
                      element.label,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: seleccion == element.value
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
