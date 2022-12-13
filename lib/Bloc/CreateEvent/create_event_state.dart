part of 'create_event_cubit.dart';

@immutable
abstract class CreateEventState {}

class CreateEventRefresh extends CreateEventState {
  final String errorMessage;
  final String confirmMessage;
  final String pathImage;

  CreateEventRefresh(this.errorMessage,this.confirmMessage,this.pathImage);
}
