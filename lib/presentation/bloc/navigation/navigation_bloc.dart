import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample/presentation/bloc/navigation/navigation_event.dart';

class NavigationBloc extends Bloc<NavigationEvent, int> {
  NavigationBloc() : super(0) {
    on<NavigateToTab>((event, emit) => emit(event.index));
  }
}