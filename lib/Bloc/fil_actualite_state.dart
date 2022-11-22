part of 'fil_actualite_cubit.dart';

@immutable
abstract class FilActualiteState {}

class FilActualiteInitial extends FilActualiteState {}

class FilActualiteLoading extends FilActualiteState {
}

class FilActualiteLoaded extends FilActualiteState {
  final List<Event> listEvent;

  FilActualiteLoaded(this.listEvent);
}

