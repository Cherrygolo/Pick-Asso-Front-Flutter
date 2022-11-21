part of 'create_event_cubit.dart';

@immutable
abstract class CreateEventState {}

class CreateEventRefresh extends CreateEventState {
  String errorMessage;

  CreateEventRefresh(this.errorMessage);
}
