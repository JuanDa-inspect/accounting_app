part of 'theme_cubit.dart';

class ThemeState extends Equatable {
  final bool showProfit;
  final bool theme;
  final int schema;

  const ThemeState(
      {this.showProfit = false, this.theme = true, this.schema = 0});

  ThemeState copyWith({bool? showProfit, bool? theme, int? schema}) {
    return ThemeState(
      showProfit: showProfit ?? this.showProfit,
      theme: theme ?? this.theme,
      schema: schema ?? this.schema,
    );
  }

  @override
  List<Object> get props => [
        showProfit,
        theme,
        schema,
      ];
}
