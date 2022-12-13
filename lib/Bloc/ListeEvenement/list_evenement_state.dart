part of 'list_evenement_cubit.dart';

@immutable
abstract class ListEvenementState {}

class ListEvenementInitial extends ListEvenementState {}

class ListEvenementLoading extends ListEvenementState {}

class ListEvenementLoaded extends ListEvenementState {
  final List<Event> listEvent;

  ListEvenementLoaded(this.listEvent);
}
