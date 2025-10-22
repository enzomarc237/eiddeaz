import 'package:design_vault/services/api_service.dart';
import 'package:flutter/widgets.dart';
import 'package:macos_ui/macos_ui.dart';

class ScreenshotsScreen extends StatefulWidget {
  const ScreenshotsScreen({super.key});

  @override
  State<ScreenshotsScreen> createState() => _ScreenshotsScreenState();
}

class _ScreenshotsScreenState extends State<ScreenshotsScreen> {
  final _searchController = TextEditingController();
  List<Map<String, dynamic>> _screenshots = [];
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _fetchScreenshots();
  }

  Future<void> _fetchScreenshots() async {
    try {
      final screenshots = await _apiService.listScreenshots();
      setState(() {
        _screenshots = screenshots;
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
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  MacosSearchField(
                    controller: _searchController,
                    placeholder: 'Search screenshots',
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      controller: scrollController,
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 200,
                        childAspectRatio: 3 / 2,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                      ),
                      itemCount: _screenshots.length,
                      itemBuilder: (context, index) {
                        final screenshot = _screenshots[index];
                        return Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: MacosColors.appleGray,
                            borderRadius: BorderRadius.circular(10),
                          ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(screenshot['title']),
                      if (screenshot['tags'] != null)
                        Wrap(
                          spacing: 4.0,
                          runSpacing: 4.0,
                          children: (screenshot['tags'] as List<String>)
                              .map((tag) => MacosChip(label: Text(tag)))
                              .toList(),
                        ),
                    ],
                  ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
