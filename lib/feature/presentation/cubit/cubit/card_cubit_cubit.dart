import 'package:appquoran/feature/data/home_repo/home_repo.dart';

import 'package:appquoran/feature/data/models/model_json/model_json.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'card_cubit_state.dart';

class CardCubitCubit extends Cubit<CardCubitState> {
  final HomeRepo homeRepo;
  CardCubitCubit(this.homeRepo) : super(CardCubitloading());

  Future<void> get() async {
    emit(CardCubitloading());
    var resultat = await homeRepo.getcard();

    resultat.fold(
      (failure) {
        print('errpor:${failure.error}');
        emit(CardCubitfailure(errmessage: failure.error.toString()));
      },
      (salate) {
        print('succes');
        print(salate.data?.date?.hijri?.weekday?.en);

        emit(CardCubitsucces(salate));
      },
    );
  }
}
