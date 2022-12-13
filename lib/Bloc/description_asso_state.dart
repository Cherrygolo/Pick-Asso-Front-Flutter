part of 'description_asso_cubit.dart';

@immutable
abstract class DescriptionAssoState {}

class DescriptionAssoInitial extends DescriptionAssoState {}

class DescriptionAssoLoading extends DescriptionAssoState {}

class DescriptionAssoLoaded extends DescriptionAssoState {
  Association asso;
  List<AssociationInfo> assoInfos;
  List<int> indexToHide;
  List<String> adressSuggetion;
  final List<Themes> listThemes;
  List<Themes> currentTheme;


  DescriptionAssoLoaded(@required this.asso,
      @required this.assoInfos, @required this.indexToHide, @required this.adressSuggetion,
      @required this.listThemes, @required this.currentTheme);


}
