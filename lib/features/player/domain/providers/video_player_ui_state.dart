import 'dart:async';

import 'package:Self.Tube/common/data/services/device/device_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VideoOverlayState {
  static const IconData emptyIcon = IconData(0);

  final bool isShown;
  final bool isScrubbing;
  final bool showFF;
  final String gestureMessage;
  final IconData gestureIcon;
  
  const VideoOverlayState({
    this.isShown = false,
    this.isScrubbing = false,
    this.showFF = false,
    this.gestureMessage = "",
    this.gestureIcon = emptyIcon
  });
  
  VideoOverlayState copyWith({
    bool? isShown, 
    bool? isScrubbing,
    bool? showFF,
    String? gestureMessage,
    IconData? gestureIcon
  }) {
    return VideoOverlayState(
      isShown: isShown ?? this.isShown,
      isScrubbing: isScrubbing ?? this.isScrubbing,
      showFF: showFF ?? this.showFF,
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

  void toggleOverlay(bool isFullscreen) {
    if (state.isShown) {
      if (isFullscreen) {
        DeviceService.showSystemUI(true);
      }
      state = state.copyWith(
        isShown: false 
      );
    } else  {
      if (isFullscreen) {
        DeviceService.showSystemUI(false);
      }
      state = state.copyWith(
        isShown: true 
      );
      _startHideTimer(isFullscreen); 
    }
  }

  void setScrubbing(bool value, bool isFullscreen) {
    if (value) {
      _overlayTimer?.cancel();
    } else {
      _startHideTimer(isFullscreen);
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
      showFF: !state.showFF
    ); 
  }

  void _startHideTimer(bool isFullscreen) {
    _overlayTimer?.cancel();
    _overlayTimer = Timer(const Duration(seconds: 3), () {
      if (!state.isScrubbing) {
        if (isFullscreen) {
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
