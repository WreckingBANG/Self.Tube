import 'package:Self.Tube/features/player/domain/providers/video_player_ui_state.dart';
import 'package:Self.Tube/features/player/domain/shortcut_handler.dart';
import 'package:Self.Tube/features/player/domain/video_player_interface.dart';
import 'package:Self.Tube/features/player/ui/overlays/bottom_controls_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/center_controls_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/fastforward_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/gesture_message.dart';
import 'package:Self.Tube/features/player/ui/overlays/top_controls_overlay.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DesktopPlayerFullscreen extends ConsumerStatefulWidget {
  final MediaPlayer player;
  final String videoTitle;
  final String videoCreator;
  const DesktopPlayerFullscreen({
    super.key,
    required this.player,
    required this.videoTitle,
    required this.videoCreator
  });

  @override
  ConsumerState<DesktopPlayerFullscreen> createState() => _DesktopPlayerFullscreenState();
}

class _DesktopPlayerFullscreenState extends ConsumerState<DesktopPlayerFullscreen> {

  @override
  Widget build(BuildContext context) {
    
    final provider = ref.read(overlayProvider.notifier);
    final overlay = ref.watch(overlayProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      body: MouseRegion(
        cursor: (!overlay.isShown)
          ? SystemMouseCursors.none
          : SystemMouseCursors.basic,
        onHover: (_) => provider.showOverlay(true),
        child: Stack(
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
            ShortcutHandler(
              player: widget.player,
              onFullscreenQuit: () {
                provider.setFullscreen(false);
                Navigator.pop(context);
              },
            ),
            Center(child: widget.player.buildView()),
            Stack(
              children: [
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
                        isDesktop: true,
                      ),
                      CenterControlsOverlay(
                        player: widget.player,
                        isDesktop: true,
                      ),
                      BottomControlsOverlay(
                        player: widget.player, 
                        fullscreen: true,
                        isDesktop: true,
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
