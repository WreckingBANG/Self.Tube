import 'dart:async';
import 'package:Self.Tube/common/data/services/settings/settings_service.dart';
import 'package:Self.Tube/features/player/domain/providers/video_player_ui_state.dart';
import 'package:Self.Tube/features/player/domain/video_player_interface.dart';
import 'package:Self.Tube/features/player/ui/overlays/bottom_controls_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/center_controls_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/fastforward_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/gesture_controls_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/gesture_message.dart';
import 'package:Self.Tube/features/player/ui/overlays/top_controls_overlay.dart';
import 'package:Self.Tube/features/player/ui/video_player_ui_fullscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MobilePlayerUI extends ConsumerStatefulWidget {
  final MediaPlayer player;
  final String videoTitle;
  final String videoCreator;

  const MobilePlayerUI({
    super.key,
    required this.player,
    required this.videoTitle,
    required this.videoCreator,
  });

  @override
  ConsumerState<MobilePlayerUI> createState() => _MobilePlayerUIState();
}

class _MobilePlayerUIState extends ConsumerState<MobilePlayerUI> {

  Future<void> _toggleFastForward(WidgetRef ref, bool toggle) async {
    if (SettingsService.vpGestureFastForward != true) return;
    if (toggle) {
      HapticFeedback.heavyImpact();
    }
    if (!widget.player.isPlaying) return;
    ref.read(overlayProvider.notifier).setFF(toggle);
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
  Widget build(BuildContext context) {
    
    final provider = ref.read(overlayProvider.notifier);
    final overlay = ref.watch(overlayProvider);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => provider.toggleOverlay(false),
      onLongPress: () => _toggleFastForward(ref, true),
      onLongPressEnd: (details) => _toggleFastForward(ref, false),
      child: Stack(
        children: [
          Center(child: widget.player.buildView()),
          Stack(
            children: [
              GestureControlsOverlay(
                player: widget.player, 
                fullscreen: false, 
                onShowMessage: provider.setMessage, 
                onOpenFullscreen: _openFullscreen
              ),
              if (overlay.gestureMessage != "" && overlay.gestureIcon != VideoOverlayState.emptyIcon)
                GestureMessage(
                  message: overlay.gestureMessage,
                  icon: overlay.gestureIcon,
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
                    Text("isMobile"),
                    CenterControlsOverlay(player: widget.player),  
                    BottomControlsOverlay(
                      player: widget.player, 
                      fullscreen: false,
                      onOpenFullscreen: _openFullscreen,
                    )
                  ],
                ),
              if (overlay.showFF) FastforwardOverlay(playbackSpeedText: "2x"),
            ],
          ),
        ],
      ),
    );
  }
}
