import 'dart:async';
import 'package:flutter/material.dart';
import 'package:template_name/core/base_state_management/state_type_enum.dart';
import 'package:template_name/core/router/app_router.dart';

abstract class BaseChangeNotifier extends ChangeNotifier {
  BaseChangeNotifier();

  bool _isDisposed = false;
  bool get isDisposed => _isDisposed;

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  StateType _state = StateType.initial;
  String? _errorMessage;

  // Getters
  String? get errorMessage => _errorMessage;
  StateType get state => _state;

  BuildContext? _context;
  BuildContext? get context => _context ?? navigatorKey.currentContext;

  void setState(StateType newState) {
    if (_isDisposed) return;
    if (_state != newState) {
      _state = newState;
      safeNotifyListeners();
    }
  }

  void safeNotifyListeners() {
    if (_isDisposed) return;
    notifyListeners();
  }

  Future<void> initController() async {
    if (_isInitialized) return;

    await _initAsync();

    _isInitialized = true;
  }

  Future<void> _initAsync() async {
    if (_isDisposed) return;

    setState(StateType.loading);

    try {
      await init();
      if (_isDisposed) return;
      setState(StateType.success);
    } catch (e) {
      if (_isDisposed) return;
      _errorMessage = e.toString();
      setState(StateType.error);
    }
  }

  Future<void> init();

  FutureOr<void> flow(
    FutureOr<void> Function() action, {
    bool showLoading = true,
    VoidCallback? onLoading,
    VoidCallback? onLoaded,
    VoidCallback? onFinally,
    FutureOr<void> Function(Object? error, StackTrace stackTrace)? onError,
  }) async {
    try {
      if (showLoading) setState(StateType.loading);
      onLoading?.call();

      await action.call();

      setState(StateType.success);
      onLoaded?.call();
    } catch (e, stackTrace) {
      _errorMessage = e.toString();
      setState(StateType.error);
      await onError?.call(e, stackTrace);
    } finally {
      onFinally?.call();
      if (!_isDisposed) notifyListeners();
    }
  }

  void setContext(BuildContext newContext) {
    if (_context == newContext) return;
    _context = newContext;
    safeNotifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _isInitialized = false;
    super.dispose();
  }
}
