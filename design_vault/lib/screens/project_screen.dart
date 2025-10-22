import 'package:design_vault/services/api_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:macos_ui/macos_ui.dart';

class ProjectScreen extends StatefulWidget {
  const ProjectScreen({super.key});

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> {
  List<Map<String, dynamic>> _projects = [];
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _fetchProjects();
  }

  Future<void> _fetchProjects() async {
    try {
      final projects = await _apiService.listProjects();
      setState(() {
        _projects = projects;
      });
    } catch (e) {
      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    return MacosScaffold(
      children: [
        ContentArea(
          builder: (context, scrollController) {
            return ListView.builder(
              controller: scrollController,
              itemCount: _projects.length,
              itemBuilder: (context, index) {
                final project = _projects[index];
                return MacosListTile(
                  leading: const MacosIcon(CupertinoIcons.folder),
                  title: Text(project['name']),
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
