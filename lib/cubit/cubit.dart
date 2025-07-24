import 'package:api_prices/cubit/states.dart';
import 'package:api_prices/network/dio_helper.dart' show DioHelper;
import 'package:flutter_bloc/flutter_bloc.dart';

class MainCubit extends Cubit<States> {
  MainCubit() : super(InitState());

  static MainCubit get(context) => BlocProvider.of(context);
  double? goldD;
  int? goldI;
  double? silverD;
  int? silverI;

  getGoldPrice() {
    DioHelper.getData('XAU/USD/')
        .then((value) {
          goldD = value.data['price'];
          goldI = goldD!.round();
          // ignore: avoid_print
          print(goldI);
          emit(GetGoldPriceStates());
        })
        .catchError((error) {
          // ignore: avoid_print
          print(error.toString());
        });
  }

  getSilverPrice() {
    DioHelper.getData('XAG/USD/')
        .then((value) {
          silverD = value.data['price'];
          silverI = silverD!.round();
          // ignore: avoid_print
          print(silverI);
          emit(GetSilverPriceStates());
        })
        .catchError((error) {
          // ignore: avoid_print
          print(error.toString());
        });
  }
}
