import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/counter_bloc.dart';

class MultiplyPage extends StatefulWidget {
  const MultiplyPage({super.key});

  @override
  State<MultiplyPage> createState() => _MultiplyPageState();
}

class _MultiplyPageState extends State<MultiplyPage> {
  final TextEditingController _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BlocBuilder<CounterBloc, int>(builder: (context, value) {
            return Text('Angka: $value', style: const TextStyle(fontSize: 32));
          }),
          const SizedBox(height: 20),
          TextField(
            controller: _ctrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Masukkan angka', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              final v = int.tryParse(_ctrl.text) ?? 0;
              context.read<CounterBloc>().add(MultiplyEvent(v));
              _ctrl.clear();
            },
            child: const Text('Kali'),
          ),
        ],
      ),
    );
  }
}
