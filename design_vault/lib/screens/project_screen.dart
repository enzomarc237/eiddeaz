import 'package:design_vault/mock_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:macos_ui/macos_ui.dart';

class ProjectScreen extends StatelessWidget {
  const ProjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = mockData['screenshots'] as List<Map<String, dynamic>>;

    return MacosScaffold(
      children: [
        ContentArea(
          builder: (context, scrollController) {
            return ListView.builder(
              controller: scrollController,
              itemCount: projects.length,
              itemBuilder: (context, index) {
                final project = projects[index];
                return MacosListTile(
                  leading: const MacosIcon(CupertinoIcons.folder),
                  title: Text(project['title']),
                  subtitle: Text(project['description']),
                  onClick: () {
                    // TODO: Navigate to project details screen
                  },
                );
              },
            );
          },
        ),
      ],
    );
  }
}
