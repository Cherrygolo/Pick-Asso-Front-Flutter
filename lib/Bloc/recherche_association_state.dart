part of 'recherche_association_cubit.dart';

@immutable
abstract class RechercheAssociationState {}

class RechercheAssociationInitial extends RechercheAssociationState {}

class RechercheAssociationLoading extends RechercheAssociationState {
}

class RechercheAssociationLoaded extends RechercheAssociationState {
  final List<Association> listAssociation;
  final List<Association> listAssociationSelected;
  final List<Themes> listThemes;

  RechercheAssociationLoaded(this.listAssociation,this.listAssociationSelected,this.listThemes);
}
