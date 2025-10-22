import 'package:design_vault/mock_data.dart';
import 'package:flutter/widgets.dart';
import 'package:macos_ui/macos_ui.dart';

class ScreenshotsScreen extends StatelessWidget {
  const ScreenshotsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenshots = mockData['screenshots'] as List<Map<String, dynamic>>;

    return MacosScaffold(
      children: [
        ContentArea(
          builder: (context, scrollController) {
            return GridView.builder(
              controller: scrollController,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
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
            );
          },
        ),
      ],
    );
  }
}
