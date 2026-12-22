import 'dart:ui';
import 'package:Self.Tube/common/data/services/settings/settings_service.dart';
import 'package:Self.Tube/features/player/domain/video_player_interface.dart';
import 'package:Self.Tube/features/player/ui/desktop/desktop_player_ui.dart';
import 'package:Self.Tube/features/player/ui/mobile/mobile_player_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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

  bool isTouch = defaultTargetPlatform == TargetPlatform.android || !RendererBinding.instance.mouseTracker.mouseIsConnected;

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerUp: (device) {
        final next = device.kind == PointerDeviceKind.touch;
        if (next != isTouch) setState(() => isTouch = next);
      },
      onPointerHover: (device) {
        if (isTouch && device.kind == PointerDeviceKind.mouse) {
          setState(() => isTouch = false);
        }
      },
      child: (isTouch && SettingsService.vpOverlayType == 0) || SettingsService.vpOverlayType == 1
          ? MobilePlayerUI(player: widget.player, videoTitle: widget.videoTitle, videoCreator: widget.videoCreator)
          : DesktopPlayerUI(player: widget.player, videoTitle: widget.videoTitle, videoCreator: widget.videoCreator),
    );
  }
}
