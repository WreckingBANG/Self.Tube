import 'dart:ui';
import 'package:Self.Tube/common/data/services/device/device_service.dart';
import 'package:Self.Tube/common/data/services/settings/settings_service.dart';
import 'package:Self.Tube/features/player/domain/video_player_interface.dart';
import 'package:Self.Tube/features/player/ui/desktop/desktop_player_ui_fullscreen.dart';
import 'package:Self.Tube/features/player/ui/mobile/mobile_player_ui_fullscreen.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VideoPlayerFullscreenUI extends ConsumerStatefulWidget {
  final MediaPlayer player;
  final String videoTitle;
  final String videoCreator;

  const VideoPlayerFullscreenUI({
    super.key,
    required this.player,
    required this.videoTitle,
    required this.videoCreator,
  });

  @override
  ConsumerState<VideoPlayerFullscreenUI> createState() => _VideoPlayerFullscreenUIState();
}

class _VideoPlayerFullscreenUIState extends ConsumerState<VideoPlayerFullscreenUI> {
  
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

  @override
  void dispose() {
    DeviceService.setFullScreen(false);
    DeviceService.setOrientation(DeviceOrientation.values);
    super.dispose();
  }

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
      child: isTouch || SettingsService.vpOverlayType == 1
          ? MobilePlayerFullscreen(player: widget.player, videoTitle: widget.videoTitle, videoCreator: widget.videoCreator)
          : DesktopPlayerFullscreen(player: widget.player, videoTitle: widget.videoTitle, videoCreator: widget.videoCreator),
    );
  }
}
