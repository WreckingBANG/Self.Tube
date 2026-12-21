import 'package:Self.Tube/common/ui/widgets/containers/list_section_container.dart';
import 'package:Self.Tube/common/ui/widgets/sections/empty_error_section.dart';
import 'package:Self.Tube/features/player/domain/video_player_service.dart';
import 'package:Self.Tube/features/videos/domain/videolist_similar_provider.dart';
import 'package:Self.Tube/features/videos/ui/sheets/video_list_bottomsheet.dart';
import 'package:Self.Tube/features/videos/ui/tiles/video_list_tile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VideoListSimilarSection extends ConsumerWidget {
  final String videoId;
  final String query;

  const VideoListSimilarSection({
    super.key,
    required this.videoId,
    required this.query,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final provider = ref.read(videoListSimilarProvider(videoId).notifier);
    final videos = ref.watch(videoListSimilarProvider(videoId));

    return videos.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => EmptyErrorSection(),
      data: (videos) {
        
        if (videos!.isEmpty) 
          return EmptyErrorSection();
         
        return SingleChildScrollView(
          child: ListSectionContainer(
            itemCount: videos.length,
            itemBuilder: (context, index) {
              final video = videos[index];
              return VideoListTile(
                video: video,
                query: query,
                hideChannel: false,
                onPress: () => VideoPlayerService.openPlayer(video.youtubeId),
                onLongPress: () {
                  showVideoListBottomSheet(
                    context: context,
                    video: video,
                    hideChannel: false,
                    onWatched: (value) => provider.setWatched(value, video.youtubeId),
                    onDelete: () => provider.deleteVideo(video.youtubeId)
                  );
                }
              );
            }
          )
        );
      }
    );
  }
}
