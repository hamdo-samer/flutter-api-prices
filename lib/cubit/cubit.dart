import 'package:api_prices/cubit/states.dart';
import 'package:api_prices/network/dio_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainCubit extends Cubit<States> {
  MainCubit() : super(InitState());

  static MainCubit get(context) => BlocProvider.of(context);
  int? goldI;
  int? silverI;
  bool failed = false;

  Future<void> getGoldPrice() => _load(true);
  Future<void> getSilverPrice() => _load(false);

  Future<void> _load(bool gold) async {
    try {
      final response = await DioHelper.getData(gold ? 'XAU/USD/' : 'XAG/USD/');
      final price = response.data['price'] as num;
      if (!price.isFinite || price <= 0) throw const FormatException();
      if (gold) {
        goldI = price.round();
      } else {
        silverI = price.round();
      }
    } catch (_) {
      failed = true;
    }
    if (!isClosed) emit(gold ? GetGoldPriceStates() : GetSilverPriceStates());
  }
}
