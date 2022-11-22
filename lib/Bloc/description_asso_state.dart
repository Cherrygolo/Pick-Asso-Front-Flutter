part of 'description_asso_cubit.dart';

@immutable
abstract class DescriptionAssoState {}

class DescriptionAssoInitial extends DescriptionAssoState {}

class DescriptionAssoLoading extends DescriptionAssoState {}

class DescriptionAssoLoaded extends DescriptionAssoState {
  Association asso;
  List<AssociationInfo> assoInfos;

  DescriptionAssoLoaded(@required this.asso, @required this.assoInfos);


}
