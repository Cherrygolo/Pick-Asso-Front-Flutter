import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:pickasso/Entity/Theme/theme.dart';
import 'package:pickasso/Entity/ThemeAssociation/themeAssociation.dart';

part 'asso_theme_state.dart';

class AssoThemeCubit extends Cubit<AssoThemeState> {

  SupabaseClient supabase = Supabase.instance.client;

  AssoThemeCubit() : super(AssoThemeInitial());

  /// Récupére la liste des themes depuis la base de données ainsi que les theme lié a
  /// une association
  void getAssoTheme (int assoId) async {
    emit(AssoThemeLoading());
    final resultTheme = await supabase.from("theme").select("*");
    List<Themes> themes = (resultTheme as List).map((theme) => Themes.fromJson(theme)).toList();
    final resultThemeAsso = await supabase.from("themeAssociation").select("*").filter("assoId", "eq", assoId.toString());
    List<ThemeAssociation> themeAsso = (resultThemeAsso as List).map((themeAsso) => ThemeAssociation.fromJson(themeAsso)).toList();
    List<Themes> currentThemes =  _getThemeFromThemeAsso(themes, themeAsso);
    emit(AssoThemeLoaded(themes, currentThemes));
  }

  List<Themes> _getThemeFromThemeAsso(List<Themes> themes , List<ThemeAssociation> themeAsso) {
    List<Themes> res = [];
    for (Themes theme in themes) {
      for (ThemeAssociation jonction in themeAsso) {
        if (theme.id == jonction.idTheme) {
          res.add(theme);
        }
      }
    }
    return res;
  }




}
