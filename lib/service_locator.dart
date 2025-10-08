import 'package:get_it/get_it.dart';
import 'package:mayor_tres_numeros/presentation/cubit/number_cubit.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerFactory(() => NumberCubit());
}
