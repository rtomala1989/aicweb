import 'package:flutter/material.dart';

import 'excel_exporter_web.dart'
    if (dart.library.io) 'excel_exporter_mobile.dart'
    if (dart.library.io) 'excel_exporter_desktop.dart' as exporter;

Future<void> exportarExcel(
  BuildContext context,
  List<Map<String, dynamic>> data,
  List<String> headers, {
  String fileName = 'archivo.xlsx',
}) {
  return exporter.exportarExcel(context, data, headers, fileName: fileName);
}
