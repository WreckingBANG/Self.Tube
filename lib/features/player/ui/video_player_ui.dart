import 'dart:async';
import 'package:Self.Tube/common/data/services/settings/settings_service.dart';
import 'package:Self.Tube/features/player/domain/providers/video_player_ui_state.dart';
import 'package:Self.Tube/features/player/domain/video_player_interface.dart';
import 'package:Self.Tube/features/player/ui/overlays/top_controls_overlay.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'video_player_ui_fullscreen.dart';
import 'overlays/gesture_message.dart';
import 'overlays/bottom_controls_overlay.dart';
import 'overlays/gesture_controls_overlay.dart';
import 'overlays/center_controls_overlay.dart';
import 'overlays/fastforward_overlay.dart';

class VideoPlayerUI extends ConsumerStatefulWidget {
  final MediaPlayer player;
  final String videoTitle;
  final String videoCreator;

  const VideoPlayerUI({
    super.key,
    required this.player,
    required this.videoTitle,
    required this.videoCreator,
  });

  @override
  ConsumerState<VideoPlayerUI> createState() => _VideoPlayerUIState();
}

class _VideoPlayerUIState extends ConsumerState<VideoPlayerUI> {
  String? _gestureMessage;
  IconData? _gestureIcon;
  Timer? _messageTimer;

  bool _showFF = false;

  void _showMessage(String message, IconData icon) {
    setState(() {
      _gestureMessage = message;
      _gestureIcon = icon;
    });
    _messageTimer?.cancel();
    _messageTimer = Timer(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() {
        _gestureMessage = null;
        _gestureIcon = null;
      });
    });
  }

  Future<void> _toggleFastForward(bool toggle) async {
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

  void _openFullscreen() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => VideoPlayerFullscreenUI(
          player: widget.player,
          videoCreator: widget.videoCreator,
          videoTitle: widget.videoTitle,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _messageTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    final provider = ref.read(overlayProvider.notifier);
    final overlay = ref.watch(overlayProvider);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: provider.toggleOverlay,
      onLongPress: () => _toggleFastForward(true),
      onLongPressEnd: (details) => _toggleFastForward(false),
      child: Stack(
        children: [
          Center(child: widget.player.buildView()),
          Stack(
            children: [
              GestureControlsOverlay(
                player: widget.player, 
                fullscreen: false, 
                onShowMessage: _showMessage, 
                onOpenFullscreen: _openFullscreen
              ),
              if (_gestureMessage != null && _gestureIcon != null)
                GestureMessage(
                  message: _gestureMessage!,
                  icon: _gestureIcon!,
                ),
              if (overlay.isShown)
                Stack(
                  children: [
                    TopControlsOverlay(
                      player: widget.player, 
                      videoCreator: widget.videoCreator, 
                      videoTitle: widget.videoTitle,
                      hideTitle: true,
                    ),
                    CenterControlsOverlay(player: widget.player),  
                    BottomControlsOverlay(
                      player: widget.player, 
                      fullscreen: false,
                      onOpenFullscreen: _openFullscreen,
                    )
                  ],
                ),
              if (_showFF) FastforwardOverlay(playbackSpeedText: "2x"),
            ],
          ),
        ],
      ),
    );
  }
}
