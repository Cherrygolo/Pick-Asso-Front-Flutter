part of 'asso_theme_cubit.dart';

@immutable
abstract class AssoThemeState {}

class AssoThemeInitial extends AssoThemeState {}

class AssoThemeLoading extends AssoThemeState {}

class AssoThemeLoaded extends AssoThemeState {
  final List<Themes> listThemes;
  final List<Themes> currentTheme;

  AssoThemeLoaded(this.listThemes, this.currentTheme);




}


