import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mayor_tres_numeros/presentation/cubit/number_cubit.dart';
import 'package:mayor_tres_numeros/presentation/widgets/number_input_field.dart';
import 'package:mayor_tres_numeros/presentation/widgets/result_display.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controllerA = TextEditingController();
  final _controllerB = TextEditingController();
  final _controllerC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mayor de Tres Números'),
      ),
      body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              NumberInputField(
                label: 'Número 1',
                onChanged: (value) {},
                controller: _controllerA,
              ),
              const SizedBox(height: 16),
              NumberInputField(
                label: 'Número 2',
                onChanged: (value) {},
                controller: _controllerB,
              ),
              const SizedBox(height: 16),
              NumberInputField(
                label: 'Número 3',
                onChanged: (value) {},
                controller: _controllerC,
              ),
              const SizedBox(height: 32),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    final a = _controllerA.text;
                    final b = _controllerB.text;
                    final c = _controllerC.text;

                    if (a.isEmpty || b.isEmpty || c.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Por favor ingresa los tres números antes de comparar'),
                        ),
                      );
                    } else {
                      context.read<NumberCubit>().compareNumbers(a, b, c);
                    }
                  },
                  child: const Text('Comparar'),
                ),
              ),
              const SizedBox(height: 32),
              BlocBuilder<NumberCubit, NumberState>(
                builder: (context, state) {
                  return ResultDisplay(result: state.resultMessage);
                },
              ),
            ],
          ),
        ),
    );
  }

  @override
  void dispose() {
    _controllerA.dispose();
    _controllerB.dispose();
    _controllerC.dispose();
    super.dispose();
  }
}
