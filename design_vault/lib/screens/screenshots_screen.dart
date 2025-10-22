import 'package:design_vault/mock_data.dart';
import 'package:flutter/widgets.dart';
import 'package:macos_ui/macos_ui.dart';

class ScreenshotsScreen extends StatefulWidget {
  const ScreenshotsScreen({super.key});

  @override
  State<ScreenshotsScreen> createState() => _ScreenshotsScreenState();
}

class _ScreenshotsScreenState extends State<ScreenshotsScreen> {
  final _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final screenshots = mockData['screenshots'] as List<Map<String, dynamic>>;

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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PushButton(
                        buttonSize: ButtonSize.large,
                        child: const Text('Mobile'),
                        onPressed: () {},
                      ),
                      const SizedBox(width: 16),
                      PushButton(
                        buttonSize: ButtonSize.large,
                        child: const Text('Web'),
                        onPressed: () {},
                      ),
                      const SizedBox(width: 16),
                      PushButton(
                        buttonSize: ButtonSize.large,
                        child: const Text('Analytics'),
                        onPressed: () {},
                      ),
                    ],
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
                      itemCount: screenshots.length,
                      itemBuilder: (context, index) {
                        final screenshot = screenshots[index];
                        return Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: MacosColors.appleGray,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(screenshot['title']),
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
