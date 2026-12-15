import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class OverlayState {
  final bool isShown;
  final bool isScrubbing;
  
  const OverlayState({
    this.isShown = false,
    this.isScrubbing = false
  });
  
  OverlayState copyWith({bool? isShown, bool? isScrubbing}) {
    return OverlayState(
      isShown: isShown ?? this.isShown,
      isScrubbing: isScrubbing ?? this.isScrubbing
    );
  }
}


class OverlayNotifier extends Notifier<OverlayState> {
  Timer? _hideTimer;
  
  @override
  OverlayState build() {
    
    ref.onDispose(() {
      _hideTimer?.cancel();
    });
    
    return OverlayState(
      isShown: false,
      isScrubbing: false
    );
  }

  void toggleOverlay() {
    if (state.isShown) {
      state = state.copyWith(
        isShown: false 
      );
    } else  {
      state = state.copyWith(
        isShown: true 
      );
      _startHideTimer(); 
    }
  }

  void setScrubbing(bool value) {
    if (value) {
      _hideTimer?.cancel();
    } else {
      _startHideTimer();
    }
  }

  void _startHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (!state.isScrubbing) {
        state = state.copyWith(isShown: false);
      }
    });
  }    
}

final overlayProvider = NotifierProvider.autoDispose<OverlayNotifier, OverlayState> (
  OverlayNotifier.new,
);
