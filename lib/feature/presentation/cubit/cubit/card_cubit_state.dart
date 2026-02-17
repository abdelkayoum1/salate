part of 'card_cubit_cubit.dart';

sealed class CardCubitState extends Equatable {
  const CardCubitState();

  @override
  List<Object> get props => [];
}

final class CardCubitInitial extends CardCubitState {}

final class CardCubitloading extends CardCubitState {}

final class CardCubitsucces extends CardCubitState {
  final ModelJson salate;

  const CardCubitsucces(this.salate);
}

final class CardCubitfailure extends CardCubitState {
  final String errmessage;

  const CardCubitfailure({required this.errmessage});
}
