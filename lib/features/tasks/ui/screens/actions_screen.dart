import 'package:Self.Tube/common/ui/widgets/containers/refresh_container.dart';
import 'package:Self.Tube/features/tasks/data/api/task_api.dart';
import 'package:Self.Tube/features/tasks/ui/dialogs/add_video_dialog.dart';
import 'package:Self.Tube/features/tasks/ui/sections/queue_section.dart';
import 'package:Self.Tube/features/tasks/ui/sections/task_section.dart';
import 'package:material_ui/material_ui.dart';
import 'package:Self.Tube/l10n/generated/app_localizations.dart';

class ActionsScreen extends StatelessWidget {
  const ActionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context, 
            builder: (context) => AddVideoDialog()
          );
        },
        child: Icon(Icons.add),
      ),
      body: RefreshContainer(
        child: CustomScrollView(
          slivers: [
            
            SliverToBoxAdapter(
              child: TaskSection(),
            ),
            
            SliverToBoxAdapter(
              child: SizedBox(height: 20),
            ),
            
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  children: [
                    Expanded(child: 
                      FilledButton(
                        onPressed: () {
                          TaskApi().rescanSubscriptions();
                        },
                        child: Text(localizations.taskRescanSubs),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(child: 
                      FilledButton(
                        onPressed: () {
                          TaskApi().startDownloads();
                        },
                        child: Text(localizations.taskStartDownloads),
                      )
                    )
                  ]
                ),
              ),
            ),
            
            SliverToBoxAdapter(
              child: SizedBox(height: 20)
            ),

            QueueSection(query: "?")
          ],
        )
      )
    );
  }
}
