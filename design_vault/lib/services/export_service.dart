import 'dart:convert';
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';

class ExportService {
  Future<void> exportData(Map<String, dynamic> data) async {
    const fileName = 'design_vault_export.json';
    final text = jsonEncode(data);
    final bytes = Uint8List.fromList(utf8.encode(text));
    final file = XFile.fromData(bytes, name: fileName, mimeType: 'application/json');
    await file.saveTo(await getSavePath(suggestedName: fileName));
  }
}
