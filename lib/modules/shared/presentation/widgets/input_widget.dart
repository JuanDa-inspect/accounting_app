import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum InputType { normal, password }

class InputWidget extends StatefulWidget {
  final String? initialValue;
  final String label;
  final IconData? prefixIcon;
  final String hintText;
  final TextInputType type;
  final String? Function(String?) validator;
  final void Function(String?) onChanged;
  final List<TextInputFormatter> formatters;
  final InputType inputType;

  const InputWidget({
    super.key,
    this.initialValue,
    required this.label,
    this.prefixIcon,
    required this.hintText,
    required this.type,
    required this.validator,
    required this.onChanged,
    required this.formatters,
    this.inputType = InputType.normal,
  });

  @override
  State<InputWidget> createState() => _InputWidgetState();
}

class _InputWidgetState extends State<InputWidget> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _showPassword = false;

  @override
  void initState() {
    super.initState();
    _controller.text = widget.initialValue ?? '';
  }

  @override
  void didUpdateWidget(covariant InputWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    final newValue = widget.initialValue;

    if (newValue != null &&
        newValue != _controller.text &&
        !_focusNode.hasFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _controller.text = newValue;
        }
      });
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  Widget toggleIconPassword(bool show) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _showPassword = !show;
        });
      },
      child: Icon(show ? Icons.visibility : Icons.visibility_off),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();

    return Column(
      key: widget.key,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            widget.label,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
        ),
        TextFormField(
          controller: _controller,
          focusNode: _focusNode,
          keyboardType: widget.type,
          inputFormatters: widget.formatters,
          textAlignVertical: TextAlignVertical.center,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          autovalidateMode: AutovalidateMode.disabled,
          style: const TextStyle(fontSize: 16),
          decoration: InputDecoration(
            prefixIcon: Icon(widget.prefixIcon, color: themeCubit.primaryColor),
            suffixIcon: widget.inputType == InputType.password
                ? toggleIconPassword(_showPassword)
                : null,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.transparent,
                width: 2.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: themeCubit.primaryColor,
                width: 2.0,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.red,
                width: 2.0,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.red,
                width: 2.0,
              ),
            ),
            hintText: widget.hintText,
            hintStyle: TextStyle(
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurface.withAlpha(128),
            ),
            filled: true,
            fillColor: themeCubit.backgroundInput,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          ),
          onChanged: widget.onChanged,
          validator: widget.validator,
          onTapOutside: (event) {
            _focusNode.unfocus();
          },
          obscureText: _showPassword,
        ),
      ],
    );
  }
}
