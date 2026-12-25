import 'package:Self.Tube/common/data/services/settings/settings_service.dart';
import 'package:Self.Tube/features/player/domain/providers/video_player_ui_state.dart';
import 'package:Self.Tube/features/player/domain/shortcut_handler.dart';
import 'package:Self.Tube/features/player/domain/video_player_interface.dart';
import 'package:Self.Tube/features/player/ui/overlays/bottom_controls_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/center_controls_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/fastforward_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/gesture_controls_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/gesture_message.dart';
import 'package:Self.Tube/features/player/ui/overlays/top_controls_overlay.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MobilePlayerFullscreen extends ConsumerStatefulWidget {
  final MediaPlayer player;
  final String videoTitle;
  final String videoCreator;
  const MobilePlayerFullscreen({
    super.key,
    required this.player,
    required this.videoTitle,
    required this.videoCreator
  });

  @override
  ConsumerState<MobilePlayerFullscreen> createState() => _MobilePlayerFullscreenState();
}

class _MobilePlayerFullscreenState extends ConsumerState<MobilePlayerFullscreen> {

  void _toggleFastForward(WidgetRef ref, bool toggle) {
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
  
  @override
  Widget build(BuildContext context) {
    
    final provider = ref.read(overlayProvider.notifier);
    final overlay = ref.watch(overlayProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => provider.toggleOverlay(),
        onLongPress: () => _toggleFastForward(ref, true),
        onLongPressEnd: (details) => _toggleFastForward(ref, false),
        child: Stack(
          children: [
            Center(child: widget.player.buildView()),
            Stack(
              children: [
                ShortcutHandler(
                  player: widget.player,
                  onFullscreenQuit: () {
                    provider.setFullscreen(false);
                    Navigator.pop(context);
                  },
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      IgnorePointer(
                        child: StreamBuilder(
                          stream: widget.player.isBuffering,
                          initialData: false,
                          builder: (context, snapshot) {
                            final isB = snapshot.data ?? false;
                            return isB 
                              ? Center(child: LoadingIndicator())
                              : SizedBox.shrink();
                          }
                        ),
                      ),
                      GestureControlsOverlay(
                        player: widget.player, 
                        fullscreen: true, 
                        onShowMessage: provider.setMessage, 
                      ),
                    ]
                  )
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
                        videoTitle: widget.videoTitle
                      ),
                      CenterControlsOverlay(
                        player: widget.player
                      ),
                      BottomControlsOverlay(
                        player: widget.player, 
                        fullscreen: true
                      )
                    ],
                  ),
                if (overlay.showFF) FastforwardOverlay(playbackSpeedText: "2x"),
              ],
            )
          ],
        ),
      ),
    );
  }
}
