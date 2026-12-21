import 'package:Self.Tube/features/player/domain/video_player_interface.dart';
import 'package:material_ui/material_ui.dart';

class CenterControlsOverlay extends StatefulWidget {
  final MediaPlayer player;
  final bool isDesktop;

  const CenterControlsOverlay({
    super.key,
    required this.player,
    this.isDesktop = false,
  });

  @override
  State<CenterControlsOverlay> createState() => _CenterControlsOverlayState();
}

class _CenterControlsOverlayState extends State<CenterControlsOverlay> {
  
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          if (!widget.isDesktop)
            IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      Colors.black.withValues(alpha: 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              ), 
            ),
          Align(
            alignment: Alignment.center,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (!widget.isDesktop)
                  StreamBuilder(
                    stream: widget.player.playingStream,
                    initialData: widget.player.isPlaying, 
                    builder: (context, snapshot) {
                      final isP = snapshot.data ?? true;
                      return IconButton(
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.transparent
                          ), 
                          color: Colors.white,
                          iconSize: 64,
                          icon: Icon(
                            isP
                              ? Icons.pause
                              : Icons.play_arrow,
                          ),
                          onPressed: () {
                            isP
                              ? widget.player.pause()
                              : widget.player.play();
                          },
                      );
                    }
                  ),
                StreamBuilder(
                  stream: widget.player.isBuffering,
                  initialData: false,
                  builder: (context, snapshot) {
                    final isB = snapshot.data ?? false;
                    return isB 
                      ? CircularProgressIndicator()
                      : SizedBox();
                  }
                )
              ],
            ) 
          )
        ],
      )
    ); 
  }
}
