import 'package:Self.Tube/features/player/domain/providers/video_player_ui_state.dart';
import 'package:Self.Tube/features/player/domain/video_player_interface.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ShortcutHandler extends ConsumerStatefulWidget {
  final MediaPlayer player;
  final Widget child;
  final VoidCallback? onFullscreen;
  final VoidCallback? onFullscreenQuit;

  const ShortcutHandler({
    super.key,
    required this.player,
    this.onFullscreen,
    this.onFullscreenQuit,
    this.child = const SizedBox.shrink()
  });
  
  @override
  ConsumerState<ShortcutHandler> createState() => _ShortcutHandlerState();
}

class _ShortcutHandlerState extends ConsumerState<ShortcutHandler> {
  
  @override
  Widget build(BuildContext context) {
    return widget.child;
  }

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
  }
  
  bool _onKey(KeyEvent event) {
    final player = widget.player;

    final provider = ref.read(overlayProvider);
    
    if (event is KeyDownEvent) {
      switch (event.logicalKey) {
         
        case LogicalKeyboardKey.space || LogicalKeyboardKey.keyK: 
          _togglePlay(player);

        case LogicalKeyboardKey.arrowLeft || LogicalKeyboardKey.keyJ:
          player.seek(Duration(seconds: player.position.inSeconds - 10));

        case LogicalKeyboardKey.arrowRight || LogicalKeyboardKey.keyL:
          player.seek(Duration(seconds: player.position.inSeconds + 10));
        
        case LogicalKeyboardKey.escape:
          if (provider.isFullscreen) widget.onFullscreenQuit?.call();

        case LogicalKeyboardKey.keyF:
          if (!provider.isFullscreen) widget.onFullscreen?.call();

        default:
          return false;

      }
      
      FocusManager.instance.primaryFocus?.unfocus();
      return true;

    }
    
    return false;
  }
  
  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    super.dispose();
  }

}

void _togglePlay(MediaPlayer player) {
  if (player.isPlaying) {
    player.pause();
  } else {
    player.play();
  }
}
