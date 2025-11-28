import 'package:bloc/bloc.dart';

abstract class CounterEvent {}

class AddEvent extends CounterEvent {
  final int value;
  AddEvent(this.value);
}

class SubtractEvent extends CounterEvent {
  final int value;
  SubtractEvent(this.value);
}

class MultiplyEvent extends CounterEvent {
  final int value;
  MultiplyEvent(this.value);
}

class CounterBloc extends Bloc<CounterEvent, int> {
  CounterBloc() : super(1) {
    on<AddEvent>((event, emit) => emit(state + event.value));
    on<SubtractEvent>((event, emit) => emit(state - event.value));
    on<MultiplyEvent>((event, emit) => emit(state * event.value));
  }
}
