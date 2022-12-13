part of 'list_abonnement_cubit.dart';

@immutable
abstract class ListAbonnementState {}

class ListAbonnementInitial extends ListAbonnementState {}

class ListAbonnementLoading extends ListAbonnementState {}

class ListAbonnementLoaded extends ListAbonnementState {
  final List<Association> listAssociation;
  final int idStudent;

  ListAbonnementLoaded(this.listAssociation, this.idStudent);
}
