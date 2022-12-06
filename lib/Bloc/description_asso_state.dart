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

  DescriptionAssoLoaded(this.asso, this.assoInfos, this.indexToHide, this.adressSuggetion);
}
