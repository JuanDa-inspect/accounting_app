import 'package:accounting_app/config/plugins/shared_preferences_plugin.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(const ThemeState());

  Future<void> toggleTheme({required bool theme}) async {
    await SharedPreferencesPlugin.setBool(key: "theme", value: theme);

    emit(state.copyWith(theme: theme));
  }

  Future<void> toggleShowProfit() async {
    final showProfit = !state.showProfit;

    await SharedPreferencesPlugin.setBool(key: "showProfit", value: showProfit);

    emit(state.copyWith(showProfit: showProfit));
  }

  Future<void> toggleSchema({required int schema}) async {
    await SharedPreferencesPlugin.setInt(key: "schema", value: schema);

    emit(state.copyWith(schema: schema));
  }

  ThemeData getTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: state.theme ? Brightness.light : Brightness.dark,
      colorSchemeSeed: colors[state.schema],
      fontFamily: GoogleFonts.inter().fontFamily,
    );
  }

  Future<void> initTheme() async {
    final theme = await SharedPreferencesPlugin.getBool(key: "theme");
    final showProfit = await SharedPreferencesPlugin.getBool(key: "showProfit");
    final schema = await SharedPreferencesPlugin.getInt(key: "schema");

    emit(state.copyWith(
      theme: theme,
      showProfit: showProfit,
      schema: schema,
    ));
  }

  List<Color> get colors => [
        const Color(0xFF30b731),
        const Color(0xFF3177B7),
        const Color(0xFFdc5757),
        const Color(0xFFa965e7),
        const Color(0xFFd75da6),
        const Color(0xFFbfae33),
      ];

  Color get primaryColor {
    if (state.schema == 0) {
      return const Color(0xFF57d157);
    } else if (state.schema == 1) {
      return const Color(0xFF599bd7);
    } else if (state.schema == 2) {
      return const Color(0xFFe98080);
    } else if (state.schema == 3) {
      return const Color(0xFFc190f0);
    } else if (state.schema == 4) {
      return const Color(0xFFe383bf);
    } else {
      return const Color(0xFFcec341);
    }
  }

  Color get secondaryColor {
    if (state.schema == 0) {
      return const Color(0xFF30b731);
    } else if (state.schema == 1) {
      return const Color(0xFF3177B7);
    } else if (state.schema == 2) {
      return const Color(0xFFdc5757);
    } else if (state.schema == 3) {
      return const Color(0xFFa965e7);
    } else if (state.schema == 4) {
      return const Color(0xFFd75da6);
    } else {
      return const Color(0xFFbfae33);
    }
  }

  Color get tertiaryColor {
    if (state.schema == 0) {
      return const Color(0xFF229723);
    } else if (state.schema == 1) {
      return const Color(0xFF2463a5);
    } else if (state.schema == 2) {
      return const Color(0xFFc83a3a);
    } else if (state.schema == 3) {
      return const Color(0xFF9445d8);
    } else if (state.schema == 4) {
      return const Color(0xFFc43e88);
    } else {
      return const Color(0xFFa48c2a);
    }
  }

  static Color get white => const Color(0xFFFFFFFF);
  static Color get grey => const Color(0x44444444);
  static Color get black => const Color(0x00000000);

  Color get backgroundInput =>
      state.theme ? const Color(0xFFf0f0f0) : const Color(0xFF2A2A2A);
  Color get backgroundReverseInput =>
      state.theme ? const Color(0xFF2A2A2A) : const Color(0xFFf0f0f0);
}
