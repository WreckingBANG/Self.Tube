import 'dart:async';
import 'package:Self.Tube/features/player/domain/providers/video_player_ui_state.dart';
import 'package:Self.Tube/features/player/domain/shortcut_handler.dart';
import 'package:Self.Tube/features/player/domain/video_player_interface.dart';
import 'package:Self.Tube/features/player/ui/overlays/bottom_controls_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/center_controls_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/fastforward_overlay.dart';
import 'package:Self.Tube/features/player/ui/overlays/gesture_message.dart';
import 'package:Self.Tube/features/player/ui/video_player_ui_fullscreen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DesktopPlayerUI extends ConsumerStatefulWidget {
  final MediaPlayer player;
  final String videoTitle;
  final String videoCreator;

  const DesktopPlayerUI({
    super.key,
    required this.player,
    required this.videoTitle,
    required this.videoCreator,
  });

  @override
  ConsumerState<DesktopPlayerUI> createState() => _DesktopPlayerUIState();
}

class _DesktopPlayerUIState extends ConsumerState<DesktopPlayerUI> {

  Future<void> _openFullscreen(WidgetRef ref) async {
    try {
      ref.read(overlayProvider.notifier).setFullscreen(true); 
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => VideoPlayerFullscreenUI(
            player: widget.player,
            videoCreator: widget.videoCreator,
            videoTitle: widget.videoTitle,
          ),
        ),
      );
    } finally {
      ref.read(overlayProvider.notifier).setFullscreen(false); 
    }
  }

  @override
  Widget build(BuildContext context) {
    
    final provider = ref.read(overlayProvider.notifier);
    final overlay = ref.watch(overlayProvider);

    return MouseRegion(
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
            onFullscreen: () => _openFullscreen(ref),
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
                    CenterControlsOverlay(
                      player: widget.player,
                      isDesktop: true,
                    ),  
                    BottomControlsOverlay(
                      player: widget.player, 
                      fullscreen: false,
                      isDesktop: true,
                      onOpenFullscreen: () => _openFullscreen(ref),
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
