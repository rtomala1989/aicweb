import 'dart:typed_data';
import 'dart:html' as html;
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';

// TODO: Migrar a package:web + js_interop en el futuro cuando esté maduro
Future<void> exportarExcel(
  BuildContext context,
  List<Map<String, dynamic>> data,
  List<String> headers, {
  String fileName = 'reporte.xlsx',
}) async {
  final excel = Excel.createExcel();
  
  final sheet = excel['Sheet1']; // ahora trabajas solo con 'Hoja1'

  // Encabezados
  sheet.appendRow(headers.map((h) => TextCellValue(h)).toList());

  // Datos
  for (final row in data) {
    sheet.appendRow(
      headers.map((h) => TextCellValue(row[h]?.toString() ?? '')).toList(),
    );
  }

  final bytes = Uint8List.fromList(excel.encode()!);

// Asegura extensión y agrega timestamp
  final timestamp = DateTime.now().toIso8601String().replaceAll(RegExp(r'[-:T.]'), '').substring(0, 14);
  String finalFileName = fileName;
  if (!finalFileName.toLowerCase().endsWith('.xlsx')) {
    finalFileName += '.xlsx';
  }
  finalFileName = finalFileName.replaceAll('.xlsx', '_$timestamp.xlsx');

  final blob = html.Blob([bytes]);
  final url = html.Url.createObjectUrlFromBlob(blob);

  final anchor = html.AnchorElement(href: url)
    ..download = finalFileName
    ..click();

  html.Url.revokeObjectUrl(url);

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Archivo descargado: $finalFileName')),
  );
}