import 'package:design_vault/mock_data.dart';
import 'package:design_vault/screens/project_screen.dart';
import 'package:design_vault/screens/screenshots_screen.dart';
import 'package:design_vault/services/export_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:macos_ui/macos_ui.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _pageIndex = 0;
  final ExportService _exportService = ExportService();

  @override
  Widget build(BuildContext context) {
    return MacosWindow(
      sidebar: Sidebar(
        minWidth: 200,
        builder: (context, scrollController) {
          return SidebarItems(
            currentIndex: _pageIndex,
            onChanged: (index) {
              setState(() => _pageIndex = index);
            },
            items: const [
              SidebarItem(
                leading: MacosIcon(CupertinoIcons.folder),
                label: Text('Projects'),
              ),
              SidebarItem(
                leading: MacosIcon(CupertinoIcons.photo_on_rectangle),
                label: Text('All Screenshots'),
              ),
            ],
            footer: Padding(
              padding: const EdgeInsets.all(16.0),
              child: PushButton(
                buttonSize: ButtonSize.large,
                child: const Text('Export Data'),
                onPressed: () {
                  _exportService.exportData(mockData);
                },
              ),
            ),
          );
        },
      ),
      child: IndexedStack(
        index: _pageIndex,
        children: const [
          ProjectScreen(),
          ScreenshotsScreen(),
        ],
      ),
    );
  }
}
