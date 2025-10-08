import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'dart:math';

class NumberState extends Equatable {
  final int a;
  final int b;
  final int c;
  final int maxNumber;
  final String resultMessage;

  const NumberState({
    this.a = 0,
    this.b = 0,
    this.c = 0,
    this.maxNumber = 0,
    this.resultMessage = ''
  });

  @override
  List<Object> get props => [a, b, c, maxNumber, resultMessage];
}

class NumberCubit extends Cubit<NumberState> {
  NumberCubit() : super(const NumberState());

  void compareNumbers(String a, String b, String c) {
    final intA = int.tryParse(a) ?? 0;
    final intB = int.tryParse(b) ?? 0;
    final intC = int.tryParse(c) ?? 0;

    final numbers = [intA, intB, intC];
    final maxNumber = numbers.reduce(max);

    final countOfMax = numbers.where((n) => n == maxNumber).length;

    if (countOfMax > 1) {
      emit(NumberState(a: intA, b: intB, c: intC, maxNumber: maxNumber, resultMessage: 'Hay números iguales mayores'));
    } else {
      emit(NumberState(a: intA, b: intB, c: intC, maxNumber: maxNumber, resultMessage: '$maxNumber'));
    }
  }
}
