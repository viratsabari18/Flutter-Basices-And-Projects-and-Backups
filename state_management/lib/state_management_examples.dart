import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:riverpod/legacy.dart';

// !provider

// class StateManagementExamples extends ChangeNotifier {

// int _count = 0;

// int get count => _count;

// void increent() {
//   _count++;
//   notifyListeners();
// }

// void decrement() {
//   _count--;
//   notifyListeners();
// }
// }

// !bloc

// abstract class Counter {}

// class Increment extends Counter {}

// class Decrement extends Counter {}

// class StateManagementExamples extends Bloc<Counter, int> {
//   StateManagementExamples() : super(0) {
//     on<Increment>((event, emit) {
//       emit(state + 1);
//     });
//      on<Decrement>((event, emit) {
//       emit(state - 1);
//     });
//   }
// }

// !riverpod

// class StateManagementExamples extends StateNotifier<int> {
//   StateManagementExamples(int value) : super(value);

//   void increment() => state++;
//   void decrement() => state--;
// }

// final statemanage = StateNotifierProvider<StateManagementExamples, int>((_) {
//   return StateManagementExamples(0);
// });

// !getx



class StateManagementExamples extends GetxController {
  RxInt count = 0.obs;

  void inc() {
    count.value++;
  }

  void dec() {
    count.value--;
  }
}


