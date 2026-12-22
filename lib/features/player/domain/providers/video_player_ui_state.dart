import 'dart:async';

import 'package:Self.Tube/common/data/services/device/device_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VideoOverlayState {
  static const IconData emptyIcon = IconData(0);

  final bool isShown;
  final bool isScrubbing;
  final bool showFF;
  final bool isFullscreen;
  final String gestureMessage;
  final IconData gestureIcon;
  
  const VideoOverlayState({
    this.isShown = false,
    this.isScrubbing = false,
    this.showFF = false,
    this.isFullscreen = false,
    this.gestureMessage = "",
    this.gestureIcon = emptyIcon
  });
  
  VideoOverlayState copyWith({
    bool? isShown, 
    bool? isScrubbing,
    bool? showFF,
    bool? isFullscreen,
    String? gestureMessage,
    IconData? gestureIcon
  }) {
    return VideoOverlayState(
      isShown: isShown ?? this.isShown,
      isScrubbing: isScrubbing ?? this.isScrubbing,
      showFF: showFF ?? this.showFF,
      isFullscreen: isFullscreen ?? this.isFullscreen,
      gestureMessage: gestureMessage ?? this.gestureMessage,
      gestureIcon: gestureIcon ?? this.gestureIcon
    );
  }
}


class OverlayNotifier extends Notifier<VideoOverlayState> {
  Timer? _overlayTimer;
  Timer? _messageTimer;
  
  @override
  VideoOverlayState build() {
    
    ref.onDispose(() {
      _overlayTimer?.cancel();
      _messageTimer?.cancel();
    });
    
    return VideoOverlayState(
      isShown: false,
      isScrubbing: false
    );
  }

  void toggleOverlay() {
    if (state.isShown) {
      if (state.isFullscreen) {
        DeviceService.showSystemUI(true);
      }
      state = state.copyWith(
        isShown: false 
      );
    } else  {
      if (state.isFullscreen) {
        DeviceService.showSystemUI(false);
      }
      state = state.copyWith(
        isShown: true 
      );
      _startHideTimer(); 
    }
  }

  void showOverlay(bool value) {
    if (value) {
      if (state.isShown != value) {
        if (state.isFullscreen) {
          DeviceService.showSystemUI(false);
        }
        state = state.copyWith(
          isShown: true 
        );
      }
      _startHideTimer(); 
    } else {
      if (state.isFullscreen) {
        DeviceService.showSystemUI(true);
      }
      state = state.copyWith(
        isShown: false
      );
    }
  }

  void setScrubbing(bool value) {
    if (value) {
      _overlayTimer?.cancel();
    } else {
      _startHideTimer();
    }
  }

  void setMessage(String message, IconData icon) {
    state = state.copyWith(
      gestureMessage: message,
      gestureIcon: icon,
    );
    _startMessageTimer();
  }

  void setFF(bool value) {
    state = state.copyWith(
      showFF: value
    ); 
  }

  void setFullscreen(bool value) {
    state = state.copyWith(
      isFullscreen: value
    ); 
  }

  void _startHideTimer() {
    _overlayTimer?.cancel();
    _overlayTimer = Timer(const Duration(seconds: 3), () {
      if (!state.isScrubbing) {
        if (state.isFullscreen) {
          DeviceService.showSystemUI(true);
        }
        state = state.copyWith(isShown: false);
      }
    });
  }

  void _startMessageTimer() {
    _messageTimer?.cancel();
    _messageTimer = Timer(const Duration(seconds: 1), () {
      state = state.copyWith(
        gestureMessage: "",
        gestureIcon: VideoOverlayState.emptyIcon
      );
    });
  }  
}

final overlayProvider = NotifierProvider.autoDispose<OverlayNotifier, VideoOverlayState> (
  OverlayNotifier.new,
);
