import 'package:flutter_bloc/flutter_bloc.dart';


class AdresseSuggestionCubit extends Cubit<List<String>> {

  AdresseSuggestionCubit() : super([]);

  void updateList(List<String> myList) {
    emit(myList);
  }
}
