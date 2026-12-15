import 'dart:async';
import 'package:Self.Tube/common/data/services/device/device_service.dart';
import 'package:Self.Tube/common/data/services/settings/settings_service.dart';
import 'package:Self.Tube/features/player/domain/providers/video_player_ui_state.dart';
import 'package:Self.Tube/features/player/domain/video_player_interface.dart';
import 'package:Self.Tube/features/player/ui/overlays/fastforward_overlay.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'overlays/bottom_controls_overlay.dart';
import 'overlays/top_controls_overlay.dart';
import 'overlays/gesture_message.dart';
import 'overlays/gesture_controls_overlay.dart';
import 'overlays/center_controls_overlay.dart';

class VideoPlayerFullscreenUI extends ConsumerStatefulWidget {
  final MediaPlayer player;
  final String videoTitle;
  final String videoCreator;
  const VideoPlayerFullscreenUI({
    super.key,
    required this.player,
    required this.videoTitle,
    required this.videoCreator
  });

  @override
  ConsumerState<VideoPlayerFullscreenUI> createState() => _VideoPlayerFullscreenUIState();
}

class _VideoPlayerFullscreenUIState extends ConsumerState<VideoPlayerFullscreenUI> {
  bool _showFF = false;
  String? _gestureMessage;
  IconData? _gestureIcon;
  Timer? _messageTimer;

  void _showMessage(String message, IconData icon) {
    setState(() {
      _gestureMessage = message;
      _gestureIcon = icon;
    });

    _messageTimer?.cancel();
    _messageTimer = Timer(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _gestureMessage = null;
          _gestureIcon = null;
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    DeviceService.setFullScreen(true);
    final size = widget.player.size;
  
    if (size.width > size.height) {
      DeviceService.setOrientation([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    } else {
      DeviceService.setOrientation([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    }
  }

  void _toggleFastForward(bool toggle) {
    if (SettingsService.vpGestureFastForward != true) return;
    if (toggle) {
      HapticFeedback.heavyImpact();
    }
    if (!widget.player.isPlaying) return;
    setState(() => _showFF = toggle);
    widget.player.setPlaybackSpeed(
      toggle ? PlaybackSpeed.x2_0 : PlaybackSpeed.x1_0,
    );
  }

  @override
  void dispose() {
    DeviceService.setFullScreen(false);
    DeviceService.setOrientation(DeviceOrientation.values);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    final provider = ref.read(overlayProvider.notifier);
    final overlay = ref.watch(overlayProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: provider.toggleOverlay,
        onLongPress: () => _toggleFastForward(true),
        onLongPressEnd: (details) => _toggleFastForward(false),
        child: Stack(
          children: [
            Center(child: widget.player.buildView()),
            Stack(
              children: [
                GestureControlsOverlay(player: widget.player, fullscreen: true, onShowMessage: _showMessage),
                if (_gestureMessage != null && _gestureIcon != null) ...[
                  GestureMessage(
                    message: _gestureMessage!,
                    icon: _gestureIcon!,
                  ),
                ],
                if (overlay.isShown) ...[
                  Stack(
                    children: [
                      TopControlsOverlay(player: widget.player, videoCreator: widget.videoCreator, videoTitle: widget.videoTitle),
                      // Center
                      CenterControlsOverlay(player: widget.player),
                      // Bottom controls
                      BottomControlsOverlay(player: widget.player, fullscreen: true)
                    ],
                  ),
                ],
                if (_showFF) FastforwardOverlay(playbackSpeedText: "2x"),
              ],
            )
          ],
        ),
      ),
    );
  }
}
