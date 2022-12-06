import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';


class AdresseSuggestionCubit extends Cubit<List<String>> {

  AdresseSuggestionCubit() : super([]);

  void updateList(List<String> myList) {
    emit(myList);
  }
}
