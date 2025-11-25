import 'package:flutter_bloc/flutter_bloc.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeState(isDarkMode: false));
  void toggleTheme() {
    emit(ThemeState(isDarkMode: !state.isDarkMode));
  }
}
