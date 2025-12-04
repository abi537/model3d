import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:model_3d_web/core/logger.dart';
class AppBlocObserver extends BlocObserver {
  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);
    logger.d("Bloc CREATED: ${bloc.runtimeType} 🚀🚀");
  }

  @override
  void onClose(BlocBase bloc) {
    logger.d("Bloc CLOSED: ${bloc.runtimeType} 🏁🏁");
    super.onClose(bloc);
  }

  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);
    if (kDebugMode) {
      logger.d("EVENT: ${bloc.runtimeType} > ${event.runtimeType}");
    }
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    logger.e('''
    ⚠️⚠️⚠️⚠️ BLOC ERROR ⚠️⚠️⚠️⚠️
    BLOC:    ${bloc.runtimeType}
    ERROR:   $error
    STACK:   ${stackTrace.toString().split('\n').take(5).join('\n')}
    ''');
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);
    if (kDebugMode) {
      logger.d('''
      ⚠️⚠️⚠️⚠️ BLOC TRANSITION ⚠️⚠️⚠️⚠️
      BLOC :  ${bloc.runtimeType}
      EVENT:  ${transition.event.runtimeType}
      FROM:   ${transition.currentState.runtimeType}
      TO:     ${transition.nextState.runtimeType}
      ''');
    }
  }
}
